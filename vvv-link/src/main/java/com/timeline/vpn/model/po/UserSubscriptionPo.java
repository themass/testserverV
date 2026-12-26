package com.timeline.vpn.model.po;

import java.util.Date;

/** Play 订阅账本：purchaseToken 归属 + 最近一次 Play 状态。 */
public class UserSubscriptionPo {
    private Long id;
    private String purchaseToken;
    private String userName;
    private String accountKey;
    private String productId;
    private String linkedPurchaseToken;
    private String subscriptionState;
    private Date expiryTime;
    private String lastOrderId;
    private String acknowledgementState;
    private Integer pendingSync;
    private String lastError;
    private Date createdAt;
    private Date updatedAt;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getPurchaseToken() {
        return purchaseToken;
    }

    public void setPurchaseToken(String purchaseToken) {
        this.purchaseToken = purchaseToken;
    }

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

    public String getProductId() {
        return productId;
    }

    public void setProductId(String productId) {
        this.productId = productId;
    }

    public String getLinkedPurchaseToken() {
        return linkedPurchaseToken;
    }

    public void setLinkedPurchaseToken(String linkedPurchaseToken) {
        this.linkedPurchaseToken = linkedPurchaseToken;
    }

    public String getSubscriptionState() {
        return subscriptionState;
    }

    public void setSubscriptionState(String subscriptionState) {
        this.subscriptionState = subscriptionState;
    }

    public Date getExpiryTime() {
        return expiryTime;
    }

    public void setExpiryTime(Date expiryTime) {
        this.expiryTime = expiryTime;
    }

    public String getLastOrderId() {
        return lastOrderId;
    }

    public void setLastOrderId(String lastOrderId) {
        this.lastOrderId = lastOrderId;
    }

    public String getAcknowledgementState() {
        return acknowledgementState;
    }

    public void setAcknowledgementState(String acknowledgementState) {
        this.acknowledgementState = acknowledgementState;
    }

    public Integer getPendingSync() {
        return pendingSync;
    }

    public void setPendingSync(Integer pendingSync) {
        this.pendingSync = pendingSync;
    }

    public String getLastError() {
        return lastError;
    }

    public void setLastError(String lastError) {
        this.lastError = lastError;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    public Date getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Date updatedAt) {
        this.updatedAt = updatedAt;
    }
}
