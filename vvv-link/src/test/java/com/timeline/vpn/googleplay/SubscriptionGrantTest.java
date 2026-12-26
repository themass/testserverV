package com.timeline.vpn.googleplay;

import com.timeline.vpn.Constant;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.Test;

import java.util.Date;

class SubscriptionGrantTest {

    @Test
    void canceledStillInsidePaidPeriodIsEntitled() {
        Date now = new Date();
        Date expiry = new Date(now.getTime() + 86_400_000L);
        Assertions.assertTrue(SubscriptionGrant.isEntitled(
            Constant.SubscriptionState.CANCELED, expiry, now));
    }

    @Test
    void expiredOrOnHoldIsNotEntitled() {
        Date now = new Date();
        Date expiry = new Date(now.getTime() + 86_400_000L);
        Assertions.assertFalse(SubscriptionGrant.isEntitled(
            Constant.SubscriptionState.EXPIRED, expiry, now));
        Assertions.assertFalse(SubscriptionGrant.isEntitled(
            Constant.SubscriptionState.ON_HOLD, expiry, now));
        Assertions.assertFalse(SubscriptionGrant.isEntitled(
            Constant.SubscriptionState.ACTIVE, new Date(now.getTime() - 1000L), now));
    }

    @Test
    void paidEndNeverMovesBackward() {
        Date current = new Date(2_000_000L);
        Date playExpiry = new Date(1_000_000L);
        Assertions.assertEquals(current, SubscriptionGrant.nextPaidEnd(current, playExpiry));
        Assertions.assertEquals(playExpiry, SubscriptionGrant.nextPaidEnd(new Date(500_000L), playExpiry));
    }

    @Test
    void accountKeyIsSixtyFourHexChars() {
        String key = SubscriptionAccountKey.of("alice");
        Assertions.assertEquals(64, key.length());
        Assertions.assertEquals(key, SubscriptionAccountKey.of("alice"));
        Assertions.assertNotEquals(key, SubscriptionAccountKey.of("bob"));
    }
}
