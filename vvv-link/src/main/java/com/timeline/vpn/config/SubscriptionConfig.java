package com.timeline.vpn.config;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;

/**
 * Google Play 订阅配置。见 bootstrap.yml 的 subscription 段。
 *
 * <p>enabled 是总开关：关掉后 /user/subscription/status.json 返回 enabled=false，
 * App 不显示订阅入口，verify 接口也直接拒绝。出问题不发改版就能下线。
 */
@Component
@ConfigurationProperties(prefix = "subscription")
public class SubscriptionConfig {

    private boolean enabled = false;

    /** Play Console 里的应用包名（与 applicationId 一致）。 */
    private String packageName = "com.openapi.ks.free1";

    /** RTDN（Pub/Sub 推送）回调的共享密钥：推送地址带 ?key=xxx，一致才处理。留空则不校验。 */
    private String rtdnKey = "";

    /** 订阅商品清单。productId 必须与 Play Console 订阅商品的商品 ID 完全一致。 */
    private List<Plan> plans = new ArrayList<>();

    public boolean isEnabled() { return enabled; }
    public void setEnabled(boolean enabled) { this.enabled = enabled; }

    public String getPackageName() { return packageName; }
    public void setPackageName(String packageName) { this.packageName = packageName; }

    public String getRtdnKey() { return rtdnKey; }
    public void setRtdnKey(String rtdnKey) { this.rtdnKey = rtdnKey; }

    public List<Plan> getPlans() { return plans; }
    public void setPlans(List<Plan> plans) { this.plans = plans; }

    public Plan findPlan(String productId) {
        if (productId == null || plans == null) return null;
        for (Plan p : plans) {
            if (productId.equals(p.getProductId())) return p;
        }
        return null;
    }

    /** 在售套餐：只保留月付。 */
    public Plan findMonthlyPlan() {
        return findPlan("vip_monthly");
    }

    public static class Plan {
        private String productId;
        private String title;
        private String desc;
        /** 购买后授予的用户等级（Constant.UserLevel），默认 1=VIP。 */
        private int level = 1;

        public String getProductId() { return productId; }
        public void setProductId(String productId) { this.productId = productId; }

        public String getTitle() { return title; }
        public void setTitle(String title) { this.title = title; }

        public String getDesc() { return desc; }
        public void setDesc(String desc) { this.desc = desc; }

        public int getLevel() { return level; }
        public void setLevel(int level) { this.level = level; }
    }
}
