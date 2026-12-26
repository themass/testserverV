-- 把旧版 vpn.user_subscription（仅 token/userName/productId）升级为完整账本。
-- 若 2026122600 已按新结构建表，本文件里的 ADD COLUMN 会因列已存在而失败，跳过即可。
-- 本文件未在任何自动化流程中执行，需要手工在目标 MySQL 实例上运行。

ALTER TABLE vpn.user_subscription
    MODIFY userName VARCHAR(64) NULL COMMENT '首次绑定的登录用户名，之后不可改绑';

ALTER TABLE vpn.user_subscription
    ADD COLUMN accountKey VARCHAR(64) NULL COMMENT 'SHA-256(userName)，对应 Play obfuscatedAccountId' AFTER userName,
    ADD COLUMN linkedPurchaseToken VARCHAR(512) NULL COMMENT 'Play 换发 token 时的上一笔 token' AFTER productId,
    ADD COLUMN subscriptionState VARCHAR(64) NULL COMMENT '最近一次 Play subscriptionState' AFTER linkedPurchaseToken,
    ADD COLUMN expiryTime DATETIME NULL COMMENT '最近一次 Play expiryTime' AFTER subscriptionState,
    ADD COLUMN lastOrderId VARCHAR(128) NULL COMMENT '最近一次 Play latestOrderId' AFTER expiryTime,
    ADD COLUMN acknowledgementState VARCHAR(64) NULL COMMENT '最近一次 Play acknowledgementState' AFTER lastOrderId,
    ADD COLUMN pendingSync TINYINT NOT NULL DEFAULT 0 COMMENT '1=待向 Play 重查或待找回用户' AFTER acknowledgementState,
    ADD COLUMN lastError VARCHAR(255) NULL AFTER pendingSync,
    ADD COLUMN createdAt DATETIME NULL AFTER lastError;

UPDATE vpn.user_subscription SET createdAt = updatedAt WHERE createdAt IS NULL;

ALTER TABLE vpn.user_subscription
    MODIFY createdAt DATETIME NOT NULL,
    ADD KEY idx_account_key (accountKey),
    ADD KEY idx_linked_token (linkedPurchaseToken),
    ADD KEY idx_pending_sync (pendingSync);

CREATE TABLE IF NOT EXISTS vpn.user_play_account (
    userName    VARCHAR(64) NOT NULL COMMENT '登录用户名',
    accountKey  VARCHAR(64) NOT NULL COMMENT 'SHA-256(userName)，购买时写入 Play',
    updatedAt   DATETIME    NOT NULL,
    PRIMARY KEY (userName),
    UNIQUE KEY uk_account_key (accountKey)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = 'Play obfuscatedAccountId 反查用户';
