package com.timeline.vpn.web.common.config;

import com.timeline.game.config.AdminTokenSource;
import com.timeline.vpn.util.Secrets;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * 管理面 token 的宿主接法（运营层 §5.6，2026-12-02）。
 *
 * vvv-game 不依赖 vvv-link，token 词表（Secrets）又在 vvv-link——所以 vvv-game 只定义
 * AdminTokenSource 接口，这里接上。token 值放 secrets.properties 的 game.admin.token，
 * 经 -Dsecrets.file 外部读取，绝不入仓；每次调用现读（换 token 编辑文件即可，不重启）。
 * 值为空/文件缺失 ⇒ Secrets.get 回空串 ⇒ /admin 整族 ADMIN_DISABLED（未配置即关闭）。
 */
@Configuration
public class GameAdminLinkConfig {

    @Bean
    public AdminTokenSource adminTokenSource() {
        return () -> Secrets.get("game.admin.token");
    }
}
