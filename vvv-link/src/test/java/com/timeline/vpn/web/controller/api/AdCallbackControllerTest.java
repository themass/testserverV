package com.timeline.vpn.web.controller.api;

import com.timeline.game.protocol.GameErrorCode;
import com.timeline.game.service.GameAdService;
import com.timeline.game.service.GameHub;
import com.timeline.game.service.GameProfileService;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import static org.mockito.ArgumentMatchers.anyInt;
import static org.mockito.ArgumentMatchers.anyLong;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * GET /api/game/v1/ad/callback 契约测试（2026-12-01 三端开工，spec §5.4 App 腿）。
 * 无 Vpn-Token（调用方是广告平台服务器），安全全靠验签 + challenge 一次性。
 * 钉 Review Focus #2：重放同一 challenge 绝不再发币；验签失败连 redeem 都不碰。
 */
class AdCallbackControllerTest {

    private GameAdService ad;
    private GameProfileService profiles;
    private GameHub hub;
    private MockMvc mvc;

    @BeforeEach
    @SuppressWarnings("unchecked")
    void setUp() {
        ad = mock(GameAdService.class);
        profiles = mock(GameProfileService.class);
        hub = mock(GameHub.class);   // final 类：Mockito 5 inline mockmaker（spring-boot-starter-test 自带）
        mvc = MockMvcBuilders.standaloneSetup(new AdCallbackController(
            provider(ad), provider(profiles), provider(hub))).build();
    }

    private static <T> ObjectProvider<T> provider(T bean) {
        ObjectProvider<T> p = mock(ObjectProvider.class);
        when(p.getIfAvailable()).thenReturn(bean);
        return p;
    }

    private static String url(String sign) {
        return "/api/game/v1/ad/callback?user_id=42&challenge=CHAL1&trans_id=T1&sign=" + sign;
    }

    @Test
    void firstCallbackRedeemsAndGrantsCoins() throws Exception {
        when(ad.redeem(42, "CHAL1")).thenReturn(new GameAdService.RedeemResult(true, 1000));
        when(profiles.adReward(eq(42L), anyLong()))
            .thenReturn(new GameProfileService.AdRewardResult(null, 30, 130));

        mvc.perform(get(url("mock")))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.errno").value(0));

        verify(profiles).adReward(eq(42L), anyLong());
        verify(hub).pushAdCoins("42", 30, 130);
    }

    @Test
    void replayedChallengeGrantsNothingButAcksOk() throws Exception {
        when(ad.redeem(42, "CHAL1")).thenReturn(new GameAdService.RedeemResult(false, 0));

        mvc.perform(get(url("mock")))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.errno").value(0));   // 对平台回 0 防重试风暴，但不发币

        verify(profiles, never()).adReward(anyLong(), anyLong());
        verify(hub, never()).pushAdCoins(anyString(), anyInt(), anyInt());
    }

    @Test
    void badSignNeverTouchesRedeem() throws Exception {
        mvc.perform(get(url("forged")))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.errno").value(org.hamcrest.Matchers.not(0)));
        verify(ad, never()).redeem(anyLong(), anyString());
    }

    @Test
    void adRewardQuotaFailureStillAcknowledgedWithoutPush() throws Exception {
        when(ad.redeem(42, "CHAL1")).thenReturn(new GameAdService.RedeemResult(true, 1000));
        when(profiles.adReward(eq(42L), anyLong()))
            .thenReturn(new GameProfileService.AdRewardResult(GameErrorCode.QUOTA_EXCEEDED, 0, 500));

        mvc.perform(get(url("mock")))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.errno").value(0));

        verify(hub, never()).pushAdCoins(anyString(), anyInt(), anyInt());
    }
}
