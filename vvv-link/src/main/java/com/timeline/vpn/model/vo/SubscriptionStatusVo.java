package com.timeline.vpn.model.vo;

import java.util.List;

/**
 * GET /api/user/subscription/status.json
 *
 * <p>enabled=false 时 App 不展示订阅入口；plans 为空 likewise。
 * paidTime 为当前订阅到期日（yyyy-MM-dd），未订阅为 null。
 */
public class SubscriptionStatusVo {

    private boolean enabled;
    private int level;
    private String paidTime;
    private List<PlanVo> plans;
    private String notice;
    /** 购买时写入 Play 的 obfuscatedAccountId，登录后才有。 */
    private String accountKey;

    public boolean isEnabled() { return enabled; }
    public void setEnabled(boolean enabled) { this.enabled = enabled; }

    public int getLevel() { return level; }
    public void setLevel(int level) { this.level = level; }

    public String getPaidTime() { return paidTime; }
    public void setPaidTime(String paidTime) { this.paidTime = paidTime; }

    public List<PlanVo> getPlans() { return plans; }
    public void setPlans(List<PlanVo> plans) { this.plans = plans; }

    public String getNotice() { return notice; }
    public void setNotice(String notice) { this.notice = notice; }

    public String getAccountKey() { return accountKey; }
    public void setAccountKey(String accountKey) { this.accountKey = accountKey; }

    public static class PlanVo {
        private String productId;
        private String title;
        private String desc;
        private int level;
        private int days;

        public String getProductId() { return productId; }
        public void setProductId(String productId) { this.productId = productId; }

        public String getTitle() { return title; }
        public void setTitle(String title) { this.title = title; }

        public String getDesc() { return desc; }
        public void setDesc(String desc) { this.desc = desc; }

        public int getLevel() { return level; }
        public void setLevel(int level) { this.level = level; }

        public int getDays() { return days; }
        public void setDays(int days) { this.days = days; }
    }
}
