package com.timeline.game.service;

import com.timeline.game.domain.Coins;
import com.timeline.game.persistence.GameCheckinMapper;
import com.timeline.game.protocol.GameErrorCode;

import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.Locale;

/**
 * 7 天连续打卡（运营层 spec §5.1/§7.2）：REWARDS=[20,30,40,50,60,80,120] 循环，
 * 断日 streak 回 1；第 8 天起连击继续涨、奖励按 (streak-1)%7 回环。
 *
 * 发币走 {@link GameWalletService#grant} 的幂等腿：entry_key checkin:{uid}:{day}
 * 撞 uk 即 applied=0（Review Focus #2 同日双点）；CHECKIN 不豁免净增封顶——
 * 打卡是可刷产出，与 LOGIN/GAME 同类。打卡状态行（game_checkin）只记 streak，
 * 与发币解耦：封顶截断也照样记（否则封顶一天会断连击链）。
 *
 * 日界：全部用 Coins.dayKey 口径（yyyy-M-d）；"昨天"经 LocalDate 算键——
 * day_key 非补零不可排序，mapper 里没有任何按 day 的扫描。
 */
public final class GameCheckinService {

    public static final int[] REWARDS = {20, 30, 40, 50, 60, 80, 120};

    private static final DateTimeFormatter DAY_FMT =
        DateTimeFormatter.ofPattern("yyyy-M-d", Locale.ROOT);

    private final GameCheckinMapper checkins;
    private final GameWalletService wallet;
    private final ZoneId zone;

    public GameCheckinService(GameCheckinMapper checkins, GameWalletService wallet, ZoneId zone) {
        this.checkins = checkins;
        this.wallet = wallet;
        this.zone = zone;
    }

    /** 打卡条展示态：连击天数（今日已打=今日值；未打=昨日值，无则 0）、今日可否、下档奖励。 */
    public record CheckinView(int streak, boolean canCheckin, int nextReward) {}

    public record CheckinOutcome(GameErrorCode error, int granted, int balance, CheckinView view) {}

    /** 打卡：已打 → granted=0 幂等回；未打 → 结算 streak 并发 REWARDS[(streak-1)%7]。 */
    public CheckinOutcome checkin(long userId, long nowMs) {
        String day = Coins.dayKey(nowMs, zone);
        if (checkins.row(userId, day) != null) {
            CheckinView v = state(userId, nowMs);
            return new CheckinOutcome(null, 0, wallet.balance(userId), v);
        }
        int streak = continuedStreak(userId, nowMs) + 1;
        int reward = REWARDS[(streak - 1) % REWARDS.length];
        var g = wallet.grant(userId, new Coins.CoinOp(Coins.CoinReason.CHECKIN,
            "checkin:" + userId + ":" + day, "checkin", nowMs, reward), zone);
        // 状态行照记（即便 applied=0：并发被 uk 挡 / 净增封顶截断——连击链不能因封顶断掉）
        checkins.upsert(userId, day, streak);
        CheckinView view = new CheckinView(streak, false, REWARDS[streak % REWARDS.length]);
        return new CheckinOutcome(null, g.applied(), wallet.balance(userId), view);
    }

    /** 只读态（GET /coins/checkin；大厅打卡条首屏用）。 */
    public CheckinView state(long userId, long nowMs) {
        String day = Coins.dayKey(nowMs, zone);
        GameCheckinMapper.CheckinRow today = checkins.row(userId, day);
        if (today != null) {
            return new CheckinView(today.streak(), false, REWARDS[today.streak() % REWARDS.length]);
        }
        int prev = continuedStreak(userId, nowMs);
        // 未打卡：今日应得档 = 打完之后的 streak = prev+1 → REWARDS[prev%7]
        return new CheckinView(prev, true, REWARDS[prev % REWARDS.length]);
    }

    // ---------------------------------------------------------------- 内部

    /** 昨日的连击数（昨日无行 = 0，断日回 1 由调用方 +1 后自然成立）。 */
    private int continuedStreak(long userId, long nowMs) {
        LocalDate yesterday = Instant.ofEpochMilli(nowMs).atZone(zone).toLocalDate().minusDays(1);
        var row = checkins.row(userId, yesterday.format(DAY_FMT));
        return row == null ? 0 : row.streak();
    }
}
