package com.timeline.vpn.model.vo;

/**
 * POST /api/user/subscription/google/verify.json
 *
 * <p>ok=true 表示服务端已用 Play Developer API 确认这笔订阅有效并把权益写进库，
 * App 收到后才 acknowledge 该笔购买。
 */
public class SubscriptionVerifyVo {

    private boolean ok;
    private String message;
    private int level;
    private String paidTime;

    public boolean isOk() { return ok; }
    public void setOk(boolean ok) { this.ok = ok; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }

    public int getLevel() { return level; }
    public void setLevel(int level) { this.level = level; }

    public String getPaidTime() { return paidTime; }
    public void setPaidTime(String paidTime) { this.paidTime = paidTime; }
}
