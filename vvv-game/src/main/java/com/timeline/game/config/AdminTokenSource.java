package com.timeline.game.config;

/**
 * 管理面 token 的取法（运营层 §5.6，2026-12-02）。
 *
 * vvv-game 不依赖 vvv-link（模块方向），Secrets 又是 vvv-link 的东西——所以这里只定义
 * 接口，宿主（vvv-link 的 GameAdminLinkConfig）接 Secrets.get("game.admin.token")。
 * 未装配本接口或取值为空串 ⇒ 整个 admin 路由族回 ADMIN_DISABLED（"未配置即关闭"语义，
 * 不做默认 token、不做角色体系）。
 */
public interface AdminTokenSource {
    /** 当前管理 token；null/空串 = 未配置（每次调用现读，换 token 不重启）。 */
    String adminToken();
}
