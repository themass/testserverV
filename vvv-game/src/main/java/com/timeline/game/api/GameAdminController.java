package com.timeline.game.api;

import com.timeline.game.config.AdminTokenSource;
import com.timeline.game.domain.Ruleset;
import com.timeline.game.persistence.GameAdminLogMapper;
import com.timeline.game.persistence.GameOpsMapper;
import com.timeline.game.protocol.GameErrorCode;
import com.timeline.game.service.GameHub;
import com.timeline.game.service.GameOpsCatalog;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.time.Clock;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/**
 * /api/game/v1/admin/**（运营层 §5.3/§5.4，2026-12-02）：场地、规则预设、房间、经济总览。
 *
 * 守卫（§5.6）：单 token（X-Admin-Token 头对 AdminTokenSource.adminToken()）。
 * token 未配置（接口没装配或取值为空串）⇒ 整个路由族一律 ADMIN_DISABLED——"未配置即关闭"，
 * 没有默认 token、没有角色体系。每个 handler 先 gate（adminGate 包内可测，仿 adGate）。
 *
 * 写路径（R2）：只改种子行——先查现值、与请求字段合并、过校验、整行 UPDATE；
 * 影响 0 行按引用不存在拒绝（VENUE_NOT_FOUND / PRESET_NOT_FOUND），不 INSERT 不 DELETE。
 * 每个成功写：catalog.refresh()（本进程立即生效）+ 一行 game_admin_log 审计。
 *
 * 装配同 GameApiController：vvv-link 只扫 com.timeline.vpn.*，本类经 GameAutoConfiguration
 * 的 @Bean 注册（@RestController 注解码只是路由映射用）。
 */
@RestController
@RequestMapping("/api/game/v1/admin")
public class GameAdminController {

    static final String HEADER = "X-Admin-Token";
    /** 审计 payload 截断长度（对齐 game_admin_log.payload VARCHAR(512)）。 */
    static final int PAYLOAD_MAX = 512;
    /** fee/reward 合法闭区间（spec §5.2：目录值域，越界拒绝）。 */
    static final int MONEY_MIN = 0, MONEY_MAX = 999;

    private final GameOpsMapper opsMapper;
    private final GameOpsCatalog catalog;
    private final GameHub hub;                        // 可空：Hub 没装配时 rooms 一律 UNSUPPORTED
    private final GameAdminLogMapper audit;
    private final AdminTokenSource tokenSource;       // 可空：未装配 = 整族关闭
    private final Clock clock;
    private final ObjectMapper json = new ObjectMapper();

    public GameAdminController(GameOpsMapper opsMapper, GameOpsCatalog catalog, GameHub hub,
                               GameAdminLogMapper audit, AdminTokenSource tokenSource, Clock clock) {
        this.opsMapper = opsMapper;
        this.catalog = catalog;
        this.hub = hub;
        this.audit = audit;
        this.tokenSource = tokenSource;
        this.clock = clock;
    }

    // ---------------------------------------------------------------- 守卫

    /**
     * 返回 null = 放行；非 null = 对应错误码。tokenSource 未装配或其值空串 ⇒ ADMIN_DISABLED
     * （每请求现读：换 token 走 secrets 文件热读，不重启）；头缺失或不一致 ⇒ NOT_AUTHED
     * （定长比较：不泄露前缀匹配信息）。
     */
    GameErrorCode adminGate(HttpServletRequest http) {
        String expected = tokenSource == null ? null : tokenSource.adminToken();
        if (expected == null || expected.isEmpty()) return GameErrorCode.ADMIN_DISABLED;
        String got = http.getHeader(HEADER);
        if (got == null
            || !java.security.MessageDigest.isEqual(
                got.getBytes(java.nio.charset.StandardCharsets.UTF_8),
                expected.getBytes(java.nio.charset.StandardCharsets.UTF_8))) {
            return GameErrorCode.NOT_AUTHED;   // 恒定时间比较：不泄露前缀/长度位
        }
        return null;
    }

    /** gate + 统一失败封装：handler 首行 `var g = gate(http); if (g != null) return fail(g);`。 */
    private <T> GameResponse<T> fail(GameErrorCode code) { return GameResponse.fail(code, null); }

    private GameErrorCode gate(HttpServletRequest http) { return adminGate(http); }

    private long nowMs() { return clock.millis(); }

    // ---------------------------------------------------------------- 场地

    /** 全量场地行（含停用行与 enabled/sortOrder——admin 要能看到并恢复停用行）。 */
    @GetMapping("/venues")
    public GameResponse<List<Map<String, Object>>> venues(HttpServletRequest http) {
        var g = gate(http);
        if (g != null) return fail(g);
        List<Map<String, Object>> rows = new ArrayList<>();
        for (var v : catalog.allVenues()) rows.add(venueRow(v));
        return GameResponse.ok(rows);
    }

    private static Map<String, Object> venueRow(GameOpsCatalog.Venue v) {
        return Map.of("capacity", v.capacity(), "preset", v.presetId(), "ticket", v.ticketId(),
            "label", v.label(), "fee", v.fee(), "reward", v.reward(),
            "enabled", v.enabled() ? 1 : 0, "sortOrder", v.sortOrder());
    }

    /**
     * 更新既有 venue 行（键 = body 里必填的 capacity/preset/ticket）。R2：无行拒绝。
     * fee/reward ∈ [0,999]；enabled ∈ {0,1,true,false}；label ≤32；sortOrder 任意 int。
     */
    @PostMapping("/venues")
    public GameResponse<Map<String, Object>> venueUpdate(HttpServletRequest http,
                                                         @RequestBody Map<String, Object> body) {
        var g = gate(http);
        if (g != null) return fail(g);
        Integer capacity = intOf(body.get("capacity"));
        String preset = strOf(body.get("preset"));
        String ticket = strOf(body.get("ticket"));
        if (capacity == null || capacity < 2 || capacity > 4
            || preset == null || preset.isBlank() || ticket == null || ticket.isBlank()) {
            return fail(GameErrorCode.BAD_SHAPE);
        }
        GameOpsMapper.VenueRow cur = opsMapper.venueRow(capacity, preset, ticket);
        if (cur == null) return fail(GameErrorCode.VENUE_NOT_FOUND);

        Integer fee = body.containsKey("fee") ? intOf(body.get("fee")) : null;
        Integer reward = body.containsKey("reward") ? intOf(body.get("reward")) : null;
        Integer enabled = body.containsKey("enabled") ? boolOf(body.get("enabled")) : null;
        Integer sortOrder = body.containsKey("sortOrder") ? intOf(body.get("sortOrder")) : null;
        String label = body.containsKey("label") ? strOf(body.get("label")) : null;
        if (body.containsKey("fee") && (fee == null || fee < MONEY_MIN || fee > MONEY_MAX)) {
            return fail(GameErrorCode.BAD_RULES);      // 数值越界同 BAD_RULES 词表（客户端按 code 分支）
        }
        if (body.containsKey("reward") && (reward == null || reward < MONEY_MIN || reward > MONEY_MAX)) {
            return fail(GameErrorCode.BAD_RULES);
        }
        if (body.containsKey("enabled") && enabled == null) return fail(GameErrorCode.BAD_SHAPE);
        if (body.containsKey("sortOrder") && sortOrder == null) return fail(GameErrorCode.BAD_SHAPE);
        if (body.containsKey("label") && (label == null || label.isBlank() || label.length() > 32)) {
            return fail(GameErrorCode.BAD_SHAPE);
        }
        if (fee == null && reward == null && enabled == null && sortOrder == null && label == null) {
            return fail(GameErrorCode.BAD_SHAPE);      // 至少要改一个字段
        }
        int n = opsMapper.updateVenue(capacity, preset, ticket,
            label != null ? label : cur.label(),
            fee != null ? fee : cur.fee(),
            reward != null ? reward : cur.reward(),
            enabled != null ? enabled : cur.enabled(),
            sortOrder != null ? sortOrder : cur.sortOrder());
        if (n == 0) return fail(GameErrorCode.VENUE_NOT_FOUND);   // 并发删除兜底（R2）
        catalog.refresh();
        audit(http, "venue.update", body);
        return GameResponse.ok(Map.of("updated", n));
    }

    // ---------------------------------------------------------------- 规则预设

    @GetMapping("/rule-presets")
    public GameResponse<List<Map<String, Object>>> rulePresets(HttpServletRequest http) {
        var g = gate(http);
        if (g != null) return fail(g);
        List<Map<String, Object>> rows = new ArrayList<>();
        for (var p : catalog.presets()) {
            rows.add(Map.of("id", p.id(), "label", p.label(), "boardSize", p.boardSize(),
                "planeCount", p.planeCount(), "turnSeconds", p.turnSeconds(),
                "hintAllowed", p.hintAllowed() ? 1 : 0, "enabled", p.enabled() ? 1 : 0));
        }
        return GameResponse.ok(rows);
    }

    /**
     * 更新既有 preset 行（id 必填；未知 id → PRESET_NOT_FOUND，不新建，R2）。
     * 给出的字段与现值合并后整体过 Ruleset.validateRuleSet（§5.3"写路径跑等价校验"）——
     * 只改 turnSeconds 也要确认合并结果仍合法（planeCount 与 boardSize 有密度耦合）。
     */
    @PostMapping("/rule-presets")
    public GameResponse<Map<String, Object>> rulePresetUpdate(HttpServletRequest http,
                                                              @RequestBody Map<String, Object> body) {
        var g = gate(http);
        if (g != null) return fail(g);
        String id = strOf(body.get("id"));
        if (id == null || id.isBlank()) return fail(GameErrorCode.BAD_SHAPE);
        GameOpsMapper.PresetRow cur = opsMapper.presetRow(id);
        if (cur == null) return fail(GameErrorCode.PRESET_NOT_FOUND);

        Integer board = body.containsKey("boardSize") ? intOf(body.get("boardSize")) : null;
        Integer planes = body.containsKey("planeCount") ? intOf(body.get("planeCount")) : null;
        Integer turn = body.containsKey("turnSeconds") ? intOf(body.get("turnSeconds")) : null;
        Integer hintBit = body.containsKey("hintAllowed") ? boolOf(body.get("hintAllowed")) : null;
        Integer enabled = body.containsKey("enabled") ? boolOf(body.get("enabled")) : null;
        String label = body.containsKey("label") ? strOf(body.get("label")) : null;
        if (body.containsKey("hintAllowed") && hintBit == null) return fail(GameErrorCode.BAD_SHAPE);
        if (body.containsKey("enabled") && enabled == null) return fail(GameErrorCode.BAD_SHAPE);
        if (body.containsKey("label") && (label == null || label.isBlank() || label.length() > 32)) {
            return fail(GameErrorCode.BAD_SHAPE);
        }
        if (board == null && planes == null && turn == null && hintBit == null
            && enabled == null && label == null) return fail(GameErrorCode.BAD_SHAPE);
        // 合并现值后整体校验（hint 与 enabled 在 RuleSet 外，先校验四个规则字段）
        int mBoard = board != null ? board : cur.boardSize();
        int mPlanes = planes != null ? planes : cur.planeCount();
        int mTurn = turn != null ? turn : cur.turnSeconds();
        boolean mHint = hintBit != null ? hintBit == 1 : cur.hintAllowed() != 0;
        Ruleset.ValidateResult r = Ruleset.validateRuleSet(mBoard, mPlanes, mTurn, mHint, true);
        if (!r.ok()) return fail(GameErrorCode.BAD_RULES);
        int n = opsMapper.updatePreset(id,
            label != null ? label : cur.label(),
            mBoard, mPlanes, mTurn, mHint ? 1 : 0,
            enabled != null ? enabled : cur.enabled());
        if (n == 0) return fail(GameErrorCode.PRESET_NOT_FOUND);
        catalog.refresh();
        audit(http, "preset.update", body);
        return GameResponse.ok(Map.of("updated", n));
    }

    // ---------------------------------------------------------------- 房间

    /** 开放好友房快照（房号/房主/成员/空闲毫秒）——内存态，重启即失（§5.4 决策）。 */
    @GetMapping("/rooms")
    public GameResponse<List<Map<String, Object>>> rooms(HttpServletRequest http) {
        var g = gate(http);
        if (g != null) return fail(g);
        if (hub == null) return fail(GameErrorCode.UNSUPPORTED);
        return GameResponse.ok(roomRows(hub.roomsSnapshot(nowMs())));
    }

    /** 装配映射拆成纯函数：Hub 行为已在 GameHubTest 钉死，这里只钉出参形状。 */
    static List<Map<String, Object>> roomRows(List<GameHub.RoomBrief> briefs) {
        List<Map<String, Object>> rows = new ArrayList<>();
        for (var b : briefs) {
            rows.add(Map.of("roomCode", b.roomCode(), "hostId", b.hostId(),
                "memberIds", b.memberIds(), "idleMs", b.idleMs()));
        }
        return rows;
    }

    /** 强关一间房（成员收 table.closed）。房不存在/已关 → ROOM_NOT_FOUND（幂等靠重复调用无副作用）。 */
    @PostMapping("/rooms")
    public GameResponse<Map<String, Object>> roomClose(HttpServletRequest http,
                                                       @RequestBody Map<String, Object> body) {
        var g = gate(http);
        if (g != null) return fail(g);
        if (hub == null) return fail(GameErrorCode.UNSUPPORTED);
        String roomCode = strOf(body.get("roomCode"));
        if (roomCode == null || roomCode.isBlank()) return fail(GameErrorCode.BAD_SHAPE);
        if (!hub.adminCloseRoom(roomCode, nowMs())) return fail(GameErrorCode.ROOM_NOT_FOUND);
        audit(http, "room.close", body);
        return GameResponse.ok(Map.of("closed", roomCode));
    }

    // ---------------------------------------------------------------- 经济总览

    /** 只读计数（运营盘上瞄一眼用）；rooms 未装配记 -1。 */
    @GetMapping("/economy/status")
    public GameResponse<Map<String, Object>> economyStatus(HttpServletRequest http) {
        var g = gate(http);
        if (g != null) return fail(g);
        long presetsEnabled = catalog.presets().stream().filter(GameOpsCatalog.Preset::enabled).count();
        return GameResponse.ok(Map.of(
            "venuesEnabled", catalog.venues().size(),
            "presetsEnabled", (int) presetsEnabled,
            "roomsOpen", hub == null ? -1 : hub.roomsSnapshot(nowMs()).size(),
            "refreshMs", catalog.refreshMs()));
    }

    // ---------------------------------------------------------------- 审计与小工具

    /** 成功写之后的审计行（who 固定 admin；payload=body JSON 截 512）。审计失败不改业务结果。 */
    private void audit(HttpServletRequest http, String action, Map<String, Object> body) {
        String payload;
        try {
            payload = json.writeValueAsString(body);
        } catch (Exception e) {
            payload = String.valueOf(body);
        }
        if (payload.length() > PAYLOAD_MAX) payload = payload.substring(0, PAYLOAD_MAX);
        try {
            audit.insert("admin", action, payload, nowMs());
        } catch (Exception ignored) {
            // 审计腿坏了不能让已经生效的业务写回滚/报错——日志面另有兜底监控（§5.6）
        }
    }

    private static Integer intOf(Object v) { return v instanceof Integer i ? i : null; }

    private static String strOf(Object v) { return v instanceof String s ? s : null; }

    /** enabled/hint 收 0/1 与 true/false 两种写法（JSON 后台手填友好）。 */
    private static Integer boolOf(Object v) {
        if (v instanceof Boolean b) return b ? 1 : 0;
        if (v instanceof Integer i && (i == 0 || i == 1)) return i;
        return null;
    }
}
