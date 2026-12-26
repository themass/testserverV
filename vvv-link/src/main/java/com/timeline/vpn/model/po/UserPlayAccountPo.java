package com.timeline.vpn.model.po;

import java.util.Date;

/** Play obfuscatedAccountId 与登录用户的反查。 */
public class UserPlayAccountPo {
    private String userName;
    private String accountKey;
    private Date updatedAt;

    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }

    public String getAccountKey() {
        return accountKey;
    }

    public void setAccountKey(String accountKey) {
        this.accountKey = accountKey;
    }

    public Date getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Date updatedAt) {
        this.updatedAt = updatedAt;
    }
}
