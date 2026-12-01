package com.timeline.vpn.wxapi;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/** 微信小程序外呼客户端的装载点（无状态、线程安全；凭据运行时从 secrets.properties 读）。 */
@Configuration
public class WxApiConfig {
    @Bean
    public WxMiniClient wxMiniClient() {
        return new WxMiniClient();
    }
}
