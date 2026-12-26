-- Google Play 订阅账本。RTDN 只有 purchaseToken，归属和最近一次 Play 状态必须落 MySQL，
-- 不能放 Redis。本文件未在任何自动化流程中执行，需要手工在目标 MySQL 实例上运行一次，
-- 且先于部署新版后端。若已经跑过旧版（只有 token/userName/productId），再跑
-- 2026122601_user_subscription_ledger.sql。

CREATE TABLE IF NOT EXISTS vpn.user_subscription (
    id                    BIGINT        NOT NULL AUTO_INCREMENT,
    purchaseToken         VARCHAR(512)  NOT NULL COMMENT 'Play purchaseToken，RTDN 用它找回用户',
    userName              VARCHAR(64)   NULL COMMENT '首次绑定的登录用户名，之后不可改绑',
    accountKey            VARCHAR(64)   NULL COMMENT 'SHA-256(userName)，对应 Play obfuscatedAccountId',
    productId             VARCHAR(64)   NULL COMMENT '最近一次校验的商品 ID',
    linkedPurchaseToken   VARCHAR(512)  NULL COMMENT 'Play 换发 token 时的上一笔 token',
    subscriptionState     VARCHAR(64)   NULL COMMENT '最近一次 Play subscriptionState',
    expiryTime            DATETIME      NULL COMMENT '最近一次 Play expiryTime',
    lastOrderId           VARCHAR(128)  NULL COMMENT '最近一次 Play latestOrderId',
    acknowledgementState  VARCHAR(64)   NULL COMMENT '最近一次 Play acknowledgementState',
    pendingSync           TINYINT       NOT NULL DEFAULT 0 COMMENT '1=待向 Play 重查或待找回用户',
    lastError             VARCHAR(255)  NULL,
    createdAt             DATETIME      NOT NULL,
    updatedAt             DATETIME      NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_purchase_token (purchaseToken),
    KEY idx_user_name (userName),
    KEY idx_account_key (accountKey),
    KEY idx_linked_token (linkedPurchaseToken),
    KEY idx_pending_sync (pendingSync)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = 'Play 订阅 token 账本与用户绑定';

CREATE TABLE IF NOT EXISTS vpn.user_play_account (
    userName    VARCHAR(64) NOT NULL COMMENT '登录用户名',
    accountKey  VARCHAR(64) NOT NULL COMMENT 'SHA-256(userName)，购买时写入 Play',
    updatedAt   DATETIME    NOT NULL,
    PRIMARY KEY (userName),
    UNIQUE KEY uk_account_key (accountKey)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = 'Play obfuscatedAccountId 反查用户';
