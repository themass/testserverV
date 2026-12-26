package com.timeline.vpn.googleplay;

import com.timeline.vpn.Constant;

import java.util.Date;

/**
 * 发货口径：只根据 Play 状态和到期时间决定给不给权益、给到哪一天。
 *
 * <p>CANCELED 表示用户关了自动续费，但当前周期已经付过钱，到期前仍应保留 VIP。
 * 到期时间只前进不后退，避免把奖励 VIP 或已写入的更晚到期日改短。
 */
public final class SubscriptionGrant {

    private SubscriptionGrant() {
    }

    /** 当前仍处于已付费可用期。 */
    public static boolean isEntitled(String state, Date expiry, Date now) {
        if (expiry == null || now == null || !expiry.after(now)) {
            return false;
        }
        return Constant.SubscriptionState.ACTIVE.equals(state)
            || Constant.SubscriptionState.IN_GRACE_PERIOD.equals(state)
            || Constant.SubscriptionState.CANCELED.equals(state);
    }

    /**
     * 新的 paidEndTime。调用方只在 {@link #isEntitled} 为 true 时使用。
     * 结果不会早于当前仍有效的 paidEndTime，也不会早于 Play 的 expiryTime。
     */
    public static Date nextPaidEnd(Date currentPaidEnd, Date playExpiry) {
        if (playExpiry == null) {
            return currentPaidEnd;
        }
        if (currentPaidEnd != null && currentPaidEnd.after(playExpiry)) {
            return currentPaidEnd;
        }
        return playExpiry;
    }
}
