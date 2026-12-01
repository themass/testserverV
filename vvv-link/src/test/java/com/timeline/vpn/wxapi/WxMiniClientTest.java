package com.timeline.vpn.wxapi;

import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.Test;

/**
 * mock 网关分支（test JVM 无 secrets.properties → secret 为空）。
 * 真实外呼分支不在单测范围（无网络、无凭据）；secret 为空且 code 不带 mock: 前缀
 * 必须明确失败，绝不发号。
 */
class WxMiniClientTest {

    private final WxMiniClient client = new WxMiniClient();

    @Test
    void mockCodeProducesDeterministicOpenid() {
        WxMiniClient.WxSession s = client.code2session("mock:abc123");
        Assertions.assertTrue(s.ok());
        Assertions.assertEquals("mock_abc123", s.openid());
        Assertions.assertNull(s.unionid());
    }

    @Test
    void plainCodeRejectedWithoutSecrets() {
        WxMiniClient.WxSession s = client.code2session("0a1b2c3d");
        Assertions.assertFalse(s.ok());
        Assertions.assertEquals("wechat appid/secret not configured", s.errmsg());
    }

    @Test
    void emptyAndNullCodeRejected() {
        Assertions.assertFalse(client.code2session(null).ok());
        Assertions.assertFalse(client.code2session("  ").ok());
    }
}
