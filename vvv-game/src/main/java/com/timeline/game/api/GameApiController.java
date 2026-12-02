package com.timeline.game.api;

import com.timeline.game.config.GameTokenResolver;
import com.timeline.game.service.GameAdService;
import com.timeline.game.service.GameCheckinService;
import com.timeline.game.service.GameOpsCatalog;
import com.timeline.game.service.GameProfileService;
import com.timeline.game.protocol.GameErrorCode;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.time.Clock;
import java.time.ZoneId;
import java.util.Map;

/**
 * /api/game/v1/**（docs/game/api.md）：打开 App 先拉一次的读接口 + 离线写（昵称、广告）。
 * 实时操作只走 WS，这里刻意不提供 HTTP 版（避免两份实现漂移）。
 *
 * 鉴权：请求头 Vpn-Token（与 vvv-link 同一 Redis 校验链路）；解不出 → errno=NOT_AUTHED。
 * 本控制器只挂在 game.enabled=true 的 AutoConfiguration 下，默认不上线。
 */
@RestController
@RequestMapping("/api/game/v1")
public class GameApiController {

    private final GameTokenResolver tokens;
    private final GameProfileService profiles;
    private final ZoneId zone;
    private final Clock clock;
    private final GameAdService ad;                 // 可空：广告腿没装配时广告入口一律关
    private final boolean adRequireCallback;
    private final GameCheckinService checkin;       // 可空：打卡腿没装配时入口回 UNSUPPORTED
    private final GameOpsCatalog ops;               // 可空：运营目录没装配时 /venues 回 UNSUPPORTED

    public GameApiController(GameTokenResolver tokens, GameProfileService profiles,
                             ZoneId zone, Clock clock) {
        this(tokens, profiles, zone, clock, null, false, null, null);
    }

    public GameApiController(GameTokenResolver tokens, GameProfileService profiles,
                             ZoneId zone, Clock clock,
                             GameAdService ad, boolean adRequireCallback) {
        this(tokens, profiles, zone, clock, ad, adRequireCallback, null, null);
    }

    public GameApiController(GameTokenResolver tokens, GameProfileService profiles,
                             ZoneId zone, Clock clock,
                             GameAdService ad, boolean adRequireCallback,
                             GameCheckinService checkin) {
        this(tokens, profiles, zone, clock, ad, adRequireCallback, checkin, null);
    }

    public GameApiController(GameTokenResolver tokens, GameProfileService profiles,
                             ZoneId zone, Clock clock,
                             GameAdService ad, boolean adRequireCallback,
                             GameCheckinService checkin, GameOpsCatalog ops) {
        this.tokens = tokens;
        this.profiles = profiles;
        this.zone = zone;
        this.clock = clock;
        this.ad = ad;
        this.adRequireCallback = adRequireCallback;
        this.checkin = checkin;
        this.ops = ops;
    }

    private long nowMs() { return clock.millis(); }

    /** 解 token；未登录返回 null（调用方回 NOT_AUTHED）。 */
    private GameTokenResolver.PlatformUser authed(HttpServletRequest request) {
        String token = request.getHeader(GameHandshakeInterceptor.HEADER);
        if (token == null || token.isBlank()) token = request.getParameter("vpnToken");
        return tokens.resolve(token);
    }

    @GetMapping("/profile")
    public GameResponse<GameProfileService.ProfileView> profile(HttpServletRequest http) {
        var user = authed(http);
        if (user == null) return unauthorized();
        return GameResponse.ok(profiles.profile(user.userId(), user.name(), nowMs()));
    }

    @PutMapping("/nickname")
    public GameResponse<GameProfileService.ProfileView> nickname(HttpServletRequest http,
                                                                 @RequestBody Map<String, Object> body) {
        var user = authed(http);
        if (user == null) return unauthorized();
        var err = profiles.setNickname(user.userId(), body.get("nickname"));
        if (err != null) return GameResponse.fail(err, null);
        return GameResponse.ok(profiles.profile(user.userId(), user.name(), nowMs()));
    }

    @GetMapping("/coins/ledger")
    public GameResponse<GameProfileService.LedgerView> ledger(HttpServletRequest http) {
        var user = authed(http);
        if (user == null) return unauthorized();
        return GameResponse.ok(profiles.coinsLedger(user.userId()));
    }

    @PostMapping("/coins/ad-reward")
    public GameResponse<Map<String, Object>> adReward(HttpServletRequest http,
                                                      @RequestBody(required = false) Map<String, Object> body) {
        var user = authed(http);
        if (user == null) return unauthorized();
        // 2026-12-01 三端开工：HTTP 腿与 WS coin.adReward 同一道 challenge 门（adGate），
        // 否则这里就是发币旁路。challenge 走 body 可选字段，与 WS data 同名。
        String challenge = body == null || !(body.get("challenge") instanceof String c) ? null : c;
        var gate = adGate(user.userId(), challenge, nowMs());
        if (gate != null) return GameResponse.fail(gate, gate == GameErrorCode.AD_TOO_FAST
            ? "领取太快了，请完整观看广告" : "广告凭证无效");
        // adRef 参与幂等键扩展位（当前词表只用 day:序号；留参给渠道回执对账，不落库）
        var r = profiles.adReward(user.userId(), nowMs());
        if (r.error() != null) return GameResponse.fail(r.error(), null);
        return GameResponse.ok(Map.of("granted", r.granted(), "balance", r.balance()));
    }

    /**
     * 广告 challenge 门（包内可测，2026-12-01）。与 GameHub 的 coin.adReward 分支严格同口径：
     * requireCallback=false（dev 开关）直通；否则 redeem 一次性 + 弱信任时序门。
     * 返回 null = 放行；非 null = 对应错误码。
     */
    GameErrorCode adGate(long userId, String challenge, long nowMs) {
        if (!adRequireCallback) return null;
        if (ad == null) return GameErrorCode.UNSUPPORTED;
        var rd = ad.redeem(userId, challenge);
        if (!rd.ok()) return GameErrorCode.AD_CHALLENGE_INVALID;
        if (!ad.weakIntervalOk(userId, rd.atMs(), nowMs)) return GameErrorCode.AD_TOO_FAST;
        return null;
    }

    @GetMapping("/coins/checkin")
    public GameResponse<GameCheckinService.CheckinView> checkinState(HttpServletRequest http) {
        var user = authed(http);
        if (user == null) return unauthorized();
        if (checkin == null) return GameResponse.fail(GameErrorCode.UNSUPPORTED, null);
        return GameResponse.ok(checkin.state(user.userId(), nowMs()));
    }

    @PostMapping("/coins/checkin")
    public GameResponse<Map<String, Object>> checkinNow(HttpServletRequest http) {
        var user = authed(http);
        if (user == null) return unauthorized();
        if (checkin == null) return GameResponse.fail(GameErrorCode.UNSUPPORTED, null);
        var r = checkin.checkin(user.userId(), nowMs());
        if (r.error() != null) return GameResponse.fail(r.error(), null);
        return GameResponse.ok(Map.of("granted", r.granted(), "balance", r.balance(),
            "streak", r.view().streak(), "nextReward", r.view().nextReward()));
    }

    /**
     * 场地目录（运营层 §5.3）：启用中的 (capacity,preset,ticket) 行 + fee/reward/label，
     * 按 sort_order。客户端据此渲染专区；拿不到（旧 jar 404/UNSUPPORTED）回退打包常量。
     * 鉴权同其余 game 路由（计划钉死），刻意不带 enabled 字段（只回真能进的场地）。
     */
    @GetMapping("/venues")
    public GameResponse<java.util.List<Map<String, Object>>> venues(HttpServletRequest http) {
        var user = authed(http);
        if (user == null) return unauthorized();
        var rows = venueRows();
        return rows == null ? GameResponse.fail(GameErrorCode.UNSUPPORTED, null)
            : GameResponse.ok(rows);
    }

    /** ops 未装配 → null（路由层转 UNSUPPORTED）。包内可测，同 adGate 的测试打法。 */
    java.util.List<Map<String, Object>> venueRows() {
        if (ops == null) return null;
        var list = new java.util.ArrayList<Map<String, Object>>();
        for (var v : ops.venues()) {
            list.add(Map.of("capacity", v.capacity(), "preset", v.presetId(),
                "ticket", v.ticketId(), "label", v.label(), "fee", v.fee(), "reward", v.reward()));
        }
        return list;
    }

    @GetMapping("/rank/list")
    public GameResponse<java.util.List<GameProfileService.RankRowEntry>> rankList(
        HttpServletRequest http, @RequestParam(value = "limit", defaultValue = "100") int limit) {
        var user = authed(http);
        if (user == null) return unauthorized();
        return GameResponse.ok(profiles.rankList(limit, nowMs()));
    }

    @GetMapping("/matches/recent")
    public GameResponse<java.util.List<GameProfileService.MatchBrief>> recent(
        HttpServletRequest http, @RequestParam(value = "limit", defaultValue = "20") int limit) {
        var user = authed(http);
        if (user == null) return unauthorized();
        return GameResponse.ok(profiles.recentMatches(user.userId(), limit));
    }

    /** 自检（无鉴权）：模块装了没、Redis/MySQL 是否读得通——只回布尔，不泄露配置。 */
    @GetMapping("/health")
    public GameResponse<Map<String, Object>> health() {
        boolean db;
        try {
            profiles.dbAlive();   // perf spec §D：SELECT 1 探针，不再扫段位表
            db = true;
        } catch (RuntimeException e) {
            db = false;
        }
        boolean redis;
        try {
            redis = tokens.redisAlive();
        } catch (RuntimeException e) {
            redis = false;
        }
        return GameResponse.ok(Map.of("module", true, "mysql", db, "redis", redis));
    }

    private static <T> GameResponse<T> unauthorized() {
        return new GameResponse<>(401, null, GameErrorCode.NOT_AUTHED.name());
    }
}
