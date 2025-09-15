-- =====================================================
-- OPTIMIZED FINTECH DATABASE SCHEMA
-- =====================================================
-- This schema addresses all critical issues for fintech applications
-- including data integrity, security, performance, and compliance

-- =====================================================
-- USERS TABLE (Optimized)
-- =====================================================
CREATE TABLE `users`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `email` VARCHAR(255) NOT NULL UNIQUE,
    `first_name` VARCHAR(255) NOT NULL,
    `last_name` VARCHAR(255) NOT NULL,
    `other_name` VARCHAR(255) NULL,
    `password_hash` VARCHAR(255) NOT NULL,
    `password_salt` VARCHAR(255) NOT NULL,
    `phone` VARCHAR(20) NOT NULL,
    `country_code` VARCHAR(5) NOT NULL,
    `kyc_status` ENUM('pending', 'in_review', 'verified', 'rejected') NOT NULL DEFAULT 'pending',
    `is_verified` TINYINT(1) NOT NULL DEFAULT 0,
    `is_email_verified` TINYINT(1) NOT NULL DEFAULT 0,
    `is_phone_verified` TINYINT(1) NOT NULL DEFAULT 0,
    `gender` ENUM('male', 'female', 'other', 'prefer_not_to_say') NULL,
    `address_line_1` VARCHAR(255) NULL,
    `address_line_2` VARCHAR(255) NULL,
    `city` VARCHAR(100) NULL,
    `state` VARCHAR(100) NULL,
    `postal_code` VARCHAR(20) NULL,
    `country` VARCHAR(100) NULL,
    `is_suspended` TINYINT(1) NOT NULL DEFAULT 0,
    `suspension_reason` TEXT NULL,
    `suspended_at` DATETIME NULL,
    `kyc_level` ENUM('basic', 'enhanced', 'premium') NOT NULL DEFAULT 'basic',
    `kyc_verified_at` DATETIME NULL,
    `kyc_expires_at` DATETIME NULL,
    `business_name` VARCHAR(255) NULL,
    `business_type` ENUM('individual', 'sole_proprietorship', 'partnership', 'corporation', 'llc') NOT NULL DEFAULT 'individual',
    `business_registration_number` VARCHAR(255) NULL,
    `failed_login_attempts` INT NOT NULL DEFAULT 0,
    `last_password_change` DATETIME NULL,
    `last_login_at` DATETIME NULL,
    `data_retention_until` DATETIME NULL,
    `consent_given_at` DATETIME NULL,
    `encryption_key_id` VARCHAR(255) NULL,
    `deleted_at` DATETIME NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `created_by` BIGINT UNSIGNED NULL,
    `updated_by` BIGINT UNSIGNED NULL,
    `deleted_by` BIGINT UNSIGNED NULL
);

-- =====================================================
-- USER VERIFICATION TABLE (Optimized)
-- =====================================================
CREATE TABLE `user_verification`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT UNSIGNED NOT NULL,
    `verification_type` ENUM('email', 'phone', 'identity', 'address', 'business') NOT NULL,
    `verification_method` ENUM('otp', 'document', 'biometric', 'manual') NOT NULL,
    `verification_code` VARCHAR(255) NOT NULL,
    `verification_token` VARCHAR(255) NOT NULL,
    `status` ENUM('pending', 'verified', 'failed', 'expired') NOT NULL DEFAULT 'pending',
    `attempts` INT NOT NULL DEFAULT 0,
    `max_attempts` INT NOT NULL DEFAULT 3,
    `expires_at` TIMESTAMP NOT NULL,
    `verified_at` DATETIME NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `created_by` BIGINT UNSIGNED NULL,
    `updated_by` BIGINT UNSIGNED NULL
);

-- =====================================================
-- USER SESSION TABLE (Optimized)
-- =====================================================
CREATE TABLE `user_session`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT UNSIGNED NOT NULL,
    `session_token` VARCHAR(255) NOT NULL UNIQUE,
    `refresh_token` VARCHAR(255) NOT NULL UNIQUE,
    `device_info` JSON NULL,
    `ip_address` VARCHAR(45) NOT NULL,
    `user_agent` TEXT NULL,
    `is_active` TINYINT(1) NOT NULL DEFAULT 1,
    `expires_at` TIMESTAMP NOT NULL,
    `last_activity_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `created_by` BIGINT UNSIGNED NULL,
    `updated_by` BIGINT UNSIGNED NULL
);

-- =====================================================
-- KYC DOCUMENT TABLE (Optimized)
-- =====================================================
CREATE TABLE `kyc_document`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT UNSIGNED NOT NULL,
    `document_type` ENUM('national_id', 'passport', 'drivers_license', 'utility_bill', 'bank_statement', 'business_registration') NOT NULL,
    `document_number` VARCHAR(255) NOT NULL,
    `file_path` VARCHAR(500) NOT NULL,
    `file_hash` VARCHAR(255) NOT NULL,
    `file_size` BIGINT UNSIGNED NULL,
    `mime_type` VARCHAR(100) NULL,
    `status` ENUM('pending', 'approved', 'rejected') NOT NULL DEFAULT 'pending',
    `rejection_reason` TEXT NULL,
    `verified` TINYINT(1) NOT NULL DEFAULT 0,
    `verified_by` BIGINT UNSIGNED NULL,
    `verified_at` DATETIME NULL,
    `expires_at` DATETIME NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `created_by` BIGINT UNSIGNED NULL,
    `updated_by` BIGINT UNSIGNED NULL
);

-- =====================================================
-- PAYMENT METHOD TABLE (Optimized)
-- =====================================================
CREATE TABLE `payment_method`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT UNSIGNED NOT NULL,
    `paystack_customer_id` VARCHAR(255) NOT NULL,
    `paystack_authorization` VARCHAR(255) NULL,
    `card_type` ENUM('visa', 'mastercard', 'verve', 'amex', 'discover') NULL,
    `last_four_digits` VARCHAR(4) NULL,
    `expiry_month` TINYINT UNSIGNED NULL,
    `expiry_year` SMALLINT UNSIGNED NULL,
    `bank_name` VARCHAR(255) NULL,
    `bank_code` VARCHAR(10) NULL,
    `account_number` VARCHAR(255) NULL,
    `account_name` VARCHAR(255) NULL,
    `payment_type` ENUM('card', 'bank_transfer', 'mobile_money', 'ussd') NOT NULL,
    `is_default` TINYINT(1) NOT NULL DEFAULT 0,
    `is_active` TINYINT(1) NOT NULL DEFAULT 1,
    `is_verified` TINYINT(1) NOT NULL DEFAULT 0,
    `verification_required` TINYINT(1) NOT NULL DEFAULT 0,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `created_by` BIGINT UNSIGNED NULL,
    `updated_by` BIGINT UNSIGNED NULL
);

-- =====================================================
-- TRANSACTIONS TABLE (Optimized)
-- =====================================================
CREATE TABLE `transactions`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT UNSIGNED NOT NULL,
    `payment_method_id` BIGINT UNSIGNED NULL,
    `paystack_reference` VARCHAR(255) NOT NULL UNIQUE,
    `paystack_transaction_id` VARCHAR(255) NOT NULL,
    `paystack_transaction_authorization_code` VARCHAR(255) NULL,
    `amount` DECIMAL(15, 2) NOT NULL,
    `currency` VARCHAR(3) NOT NULL DEFAULT 'NGN',
    `description` TEXT NULL,
    `status` ENUM('pending', 'success', 'failed', 'cancelled', 'reversed', 'refunded') NOT NULL DEFAULT 'pending',
    `fee` DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    `net_amount` DECIMAL(15, 2) NOT NULL,
    `exchange_rate` DECIMAL(10, 6) NULL,
    `transaction_type` ENUM('payment', 'refund', 'chargeback', 'reversal', 'transfer', 'withdrawal', 'deposit') NOT NULL,
    `transaction_category` ENUM('purchase', 'subscription', 'transfer', 'withdrawal', 'deposit', 'refund') NOT NULL DEFAULT 'purchase',
    `metadata` JSON NULL,
    `customer_email` VARCHAR(255) NULL,
    `customer_name` VARCHAR(255) NULL,
    `reference` VARCHAR(255) NULL,
    `external_reference` VARCHAR(255) NULL,
    `processed_at` DATETIME NULL,
    `failed_at` DATETIME NULL,
    `failure_reason` TEXT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `created_by` BIGINT UNSIGNED NULL,
    `updated_by` BIGINT UNSIGNED NULL
);

-- =====================================================
-- AUDIT LOG TABLE (New)
-- =====================================================
CREATE TABLE `audit_log`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `table_name` VARCHAR(100) NOT NULL,
    `record_id` BIGINT UNSIGNED NOT NULL,
    `action` ENUM('INSERT', 'UPDATE', 'DELETE') NOT NULL,
    `old_values` JSON NULL,
    `new_values` JSON NULL,
    `user_id` BIGINT UNSIGNED NULL,
    `ip_address` VARCHAR(45) NULL,
    `user_agent` TEXT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- FOREIGN KEY CONSTRAINTS
-- =====================================================
ALTER TABLE `user_verification` 
    ADD CONSTRAINT `user_verification_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

ALTER TABLE `user_session` 
    ADD CONSTRAINT `user_session_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

ALTER TABLE `kyc_document` 
    ADD CONSTRAINT `kyc_document_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

ALTER TABLE `payment_method` 
    ADD CONSTRAINT `payment_method_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

ALTER TABLE `transactions` 
    ADD CONSTRAINT `transactions_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE RESTRICT;

ALTER TABLE `transactions` 
    ADD CONSTRAINT `transactions_payment_method_id_foreign` 
    FOREIGN KEY(`payment_method_id`) REFERENCES `payment_method`(`id`) ON DELETE SET NULL;

-- =====================================================
-- PERFORMANCE INDEXES
-- =====================================================

-- Users table indexes
CREATE INDEX `idx_users_email` ON `users`(`email`);
CREATE INDEX `idx_users_phone` ON `users`(`phone`);
CREATE INDEX `idx_users_kyc_status` ON `users`(`kyc_status`);
CREATE INDEX `idx_users_is_verified` ON `users`(`is_verified`);
CREATE INDEX `idx_users_created_at` ON `users`(`created_at`);
CREATE INDEX `idx_users_deleted_at` ON `users`(`deleted_at`);
CREATE INDEX `idx_users_kyc_level` ON `users`(`kyc_level`);

-- User verification indexes
CREATE INDEX `idx_user_verification_user_id` ON `user_verification`(`user_id`);
CREATE INDEX `idx_user_verification_type` ON `user_verification`(`verification_type`);
CREATE INDEX `idx_user_verification_status` ON `user_verification`(`status`);
CREATE INDEX `idx_user_verification_code` ON `user_verification`(`verification_code`);
CREATE INDEX `idx_user_verification_token` ON `user_verification`(`verification_token`);

-- User session indexes
CREATE INDEX `idx_user_session_user_id` ON `user_session`(`user_id`);
CREATE INDEX `idx_user_session_token` ON `user_session`(`session_token`);
CREATE INDEX `idx_user_session_refresh_token` ON `user_session`(`refresh_token`);
CREATE INDEX `idx_user_session_is_active` ON `user_session`(`is_active`);
CREATE INDEX `idx_user_session_expires_at` ON `user_session`(`expires_at`);

-- KYC document indexes
CREATE INDEX `idx_kyc_document_user_id` ON `kyc_document`(`user_id`);
CREATE INDEX `idx_kyc_document_type` ON `kyc_document`(`document_type`);
CREATE INDEX `idx_kyc_document_status` ON `kyc_document`(`status`);
CREATE INDEX `idx_kyc_document_verified` ON `kyc_document`(`verified`);

-- Payment method indexes
CREATE INDEX `idx_payment_method_user_id` ON `payment_method`(`user_id`);
CREATE INDEX `idx_payment_method_type` ON `payment_method`(`payment_type`);
CREATE INDEX `idx_payment_method_is_default` ON `payment_method`(`is_default`);
CREATE INDEX `idx_payment_method_is_active` ON `payment_method`(`is_active`);
CREATE INDEX `idx_payment_method_paystack_customer_id` ON `payment_method`(`paystack_customer_id`);

-- Transaction indexes
CREATE INDEX `idx_transactions_user_id` ON `transactions`(`user_id`);
CREATE INDEX `idx_transactions_status` ON `transactions`(`status`);
CREATE INDEX `idx_transactions_type` ON `transactions`(`transaction_type`);
CREATE INDEX `idx_transactions_category` ON `transactions`(`transaction_category`);
CREATE INDEX `idx_transactions_created_at` ON `transactions`(`created_at`);
CREATE INDEX `idx_transactions_amount` ON `transactions`(`amount`);
CREATE INDEX `idx_transactions_currency` ON `transactions`(`currency`);
CREATE INDEX `idx_transactions_paystack_reference` ON `transactions`(`paystack_reference`);
CREATE INDEX `idx_transactions_payment_method_id` ON `transactions`(`payment_method_id`);

-- Composite indexes for common queries
CREATE INDEX `idx_transactions_user_status_created` ON `transactions`(`user_id`, `status`, `created_at`);
CREATE INDEX `idx_transactions_user_type_created` ON `transactions`(`user_id`, `transaction_type`, `created_at`);
CREATE INDEX `idx_users_kyc_status_created` ON `users`(`kyc_status`, `created_at`);

-- Audit log indexes
CREATE INDEX `idx_audit_log_table_record` ON `audit_log`(`table_name`, `record_id`);
CREATE INDEX `idx_audit_log_user_id` ON `audit_log`(`user_id`);
CREATE INDEX `idx_audit_log_created_at` ON `audit_log`(`created_at`);

-- =====================================================
-- CHECK CONSTRAINTS
-- =====================================================

-- Email format validation
ALTER TABLE `users` ADD CONSTRAINT `chk_users_email_format` 
    CHECK (`email` REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$');

-- Phone number validation (basic)
ALTER TABLE `users` ADD CONSTRAINT `chk_users_phone_format` 
    CHECK (`phone` REGEXP '^[0-9+\\-\\s()]+$');

-- Amount validation
ALTER TABLE `transactions` ADD CONSTRAINT `chk_transactions_amount_positive` 
    CHECK (`amount` > 0);

-- Fee validation
ALTER TABLE `transactions` ADD CONSTRAINT `chk_transactions_fee_non_negative` 
    CHECK (`fee` >= 0);

-- Net amount validation
ALTER TABLE `transactions` ADD CONSTRAINT `chk_transactions_net_amount_positive` 
    CHECK (`net_amount` > 0);

-- =====================================================
-- TRIGGERS FOR AUDIT LOGGING
-- =====================================================

DELIMITER $$

-- Users table audit trigger
CREATE TRIGGER `users_audit_insert` 
    AFTER INSERT ON `users` 
    FOR EACH ROW 
BEGIN
    INSERT INTO `audit_log` (`table_name`, `record_id`, `action`, `new_values`, `user_id`, `created_at`)
    VALUES ('users', NEW.id, 'INSERT', JSON_OBJECT(
        'email', NEW.email,
        'first_name', NEW.first_name,
        'last_name', NEW.last_name,
        'kyc_status', NEW.kyc_status,
        'is_verified', NEW.is_verified
    ), NEW.created_by, NOW());
END$$

CREATE TRIGGER `users_audit_update` 
    AFTER UPDATE ON `users` 
    FOR EACH ROW 
BEGIN
    INSERT INTO `audit_log` (`table_name`, `record_id`, `action`, `old_values`, `new_values`, `user_id`, `created_at`)
    VALUES ('users', NEW.id, 'UPDATE', JSON_OBJECT(
        'email', OLD.email,
        'kyc_status', OLD.kyc_status,
        'is_verified', OLD.is_verified,
        'is_suspended', OLD.is_suspended
    ), JSON_OBJECT(
        'email', NEW.email,
        'kyc_status', NEW.kyc_status,
        'is_verified', NEW.is_verified,
        'is_suspended', NEW.is_suspended
    ), NEW.updated_by, NOW());
END$$

-- Transactions table audit trigger
CREATE TRIGGER `transactions_audit_insert` 
    AFTER INSERT ON `transactions` 
    FOR EACH ROW 
BEGIN
    INSERT INTO `audit_log` (`table_name`, `record_id`, `action`, `new_values`, `user_id`, `created_at`)
    VALUES ('transactions', NEW.id, 'INSERT', JSON_OBJECT(
        'user_id', NEW.user_id,
        'amount', NEW.amount,
        'currency', NEW.currency,
        'status', NEW.status,
        'transaction_type', NEW.transaction_type
    ), NEW.created_by, NOW());
END$$

CREATE TRIGGER `transactions_audit_update` 
    AFTER UPDATE ON `transactions` 
    FOR EACH ROW 
BEGIN
    INSERT INTO `audit_log` (`table_name`, `record_id`, `action`, `old_values`, `new_values`, `user_id`, `created_at`)
    VALUES ('transactions', NEW.id, 'UPDATE', JSON_OBJECT(
        'status', OLD.status,
        'amount', OLD.amount
    ), JSON_OBJECT(
        'status', NEW.status,
        'amount', NEW.amount
    ), NEW.updated_by, NOW());
END$$

DELIMITER ;

-- =====================================================
-- VIEWS FOR COMMON QUERIES
-- =====================================================

-- Active users view
CREATE VIEW `active_users` AS
SELECT 
    u.id,
    u.email,
    u.first_name,
    u.last_name,
    u.kyc_status,
    u.is_verified,
    u.created_at
FROM `users` u
WHERE u.deleted_at IS NULL 
    AND u.is_suspended = 0;

-- Transaction summary view
CREATE VIEW `transaction_summary` AS
SELECT 
    t.user_id,
    u.email,
    COUNT(*) as total_transactions,
    SUM(CASE WHEN t.status = 'success' THEN 1 ELSE 0 END) as successful_transactions,
    SUM(CASE WHEN t.status = 'success' THEN t.amount ELSE 0 END) as total_amount,
    AVG(CASE WHEN t.status = 'success' THEN t.amount ELSE NULL END) as average_amount,
    MAX(t.created_at) as last_transaction_date
FROM `transactions` t
JOIN `users` u ON t.user_id = u.id
WHERE u.deleted_at IS NULL
GROUP BY t.user_id, u.email;

-- =====================================================
-- STORED PROCEDURES
-- =====================================================

-- Procedure to get user transaction history
DELIMITER $$
CREATE PROCEDURE `GetUserTransactionHistory`(
    IN p_user_id BIGINT UNSIGNED,
    IN p_limit INT DEFAULT 50,
    IN p_offset INT DEFAULT 0
)
BEGIN
    SELECT 
        t.id,
        t.paystack_reference,
        t.amount,
        t.currency,
        t.status,
        t.transaction_type,
        t.description,
        t.created_at
    FROM `transactions` t
    WHERE t.user_id = p_user_id
    ORDER BY t.created_at DESC
    LIMIT p_limit OFFSET p_offset;
END$$
DELIMITER ;

-- Procedure to update user KYC status
DELIMITER $$
CREATE PROCEDURE `UpdateUserKYCStatus`(
    IN p_user_id BIGINT UNSIGNED,
    IN p_kyc_status ENUM('pending', 'in_review', 'verified', 'rejected'),
    IN p_updated_by BIGINT UNSIGNED
)
BEGIN
    UPDATE `users` 
    SET 
        kyc_status = p_kyc_status,
        kyc_verified_at = CASE WHEN p_kyc_status = 'verified' THEN NOW() ELSE kyc_verified_at END,
        updated_by = p_updated_by,
        updated_at = NOW()
    WHERE id = p_user_id;
END$$
DELIMITER ;

-- =====================================================
-- COMMENTS AND DOCUMENTATION
-- =====================================================

-- Table comments
ALTER TABLE `users` COMMENT = 'User accounts and profile information';
ALTER TABLE `user_verification` COMMENT = 'User verification codes and tokens';
ALTER TABLE `user_session` COMMENT = 'Active user sessions and authentication tokens';
ALTER TABLE `kyc_document` COMMENT = 'KYC documents and verification status';
ALTER TABLE `payment_method` COMMENT = 'User payment methods and cards';
ALTER TABLE `transactions` COMMENT = 'Financial transactions and payments';
ALTER TABLE `audit_log` COMMENT = 'Audit trail for all data changes';

-- =====================================================
-- SAMPLE DATA (Optional - for testing)
-- =====================================================

-- Insert sample user (password: 'password123' hashed with bcrypt)
-- INSERT INTO `users` (
--     email, first_name, last_name, password_hash, password_salt, 
--     phone, country_code, kyc_status, is_verified, consent_given_at
-- ) VALUES (
--     'test@example.com', 'John', 'Doe', 
--     '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj4J/HSyK8m2', 
--     'salt123', '+2348012345678', '+234', 'pending', 0, NOW()
-- );

-- =====================================================
-- END OF OPTIMIZED SCHEMA
-- =====================================================
