-- Add up migration script here
-- =====================================================
-- CREATE USER DEDICATED VIRTUAL ACCOUNTS TABLE MIGRATION
-- =====================================================
-- This migration creates the user_dva table for storing dedicated virtual account details

CREATE TABLE `user_dva`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT UNSIGNED NOT NULL,
    `account_name` VARCHAR(255) NOT NULL,
    `account_number` VARCHAR(50) NOT NULL,
    `bank_code` VARCHAR(10) NOT NULL,
    `bank_name` VARCHAR(255) NOT NULL,
    `bank_slug` VARCHAR(100) NULL,
    `bank_longcode` VARCHAR(20) NULL,
    `currency` VARCHAR(3) NOT NULL DEFAULT 'NGN',
    `country` VARCHAR(2) NOT NULL DEFAULT 'NG',
    `account_type` ENUM('savings', 'current', 'business') NOT NULL DEFAULT 'savings',
    `status` ENUM('active', 'inactive', 'suspended', 'closed') NOT NULL DEFAULT 'active',
    `is_primary` TINYINT(1) NOT NULL DEFAULT 0,
    `is_verified` TINYINT(1) NOT NULL DEFAULT 0,
    `verification_status` ENUM('pending', 'verified', 'failed', 'expired') NOT NULL DEFAULT 'pending',
    `paystack_dva_id` BIGINT UNSIGNED NULL,
    `paystack_customer_id` VARCHAR(255) NULL,
    `daily_limit` DECIMAL(15,2) NULL,
    `monthly_limit` DECIMAL(15,2) NULL,
    `transaction_limit` DECIMAL(15,2) NULL,
    `minimum_balance` DECIMAL(15,2) NULL DEFAULT 0.00,
    `maximum_balance` DECIMAL(15,2) NULL,
    `interest_rate` DECIMAL(5,4) NULL,
    `fees_structure` JSON NULL,
    `regulatory_approval` TINYINT(1) NOT NULL DEFAULT 0,
    `compliance_approval` TINYINT(1) NOT NULL DEFAULT 0,
    `risk_assessment_score` INT NULL,
    `risk_level` ENUM('low', 'medium', 'high') NOT NULL DEFAULT 'low',
    `activation_date` DATETIME NULL,
    `last_activity_at` DATETIME NULL,
    `closed_at` DATETIME NULL,
    `closed_reason` TEXT NULL,
    `metadata` JSON NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `created_by` BIGINT UNSIGNED NULL,
    `updated_by` BIGINT UNSIGNED NULL,
    `deleted_by` BIGINT UNSIGNED NULL,
    `deleted_at` DATETIME NULL
);

-- =====================================================
-- FOREIGN KEY CONSTRAINTS
-- =====================================================

-- Link to users table
ALTER TABLE `user_dva` ADD CONSTRAINT `fk_user_dva_user_id` 
    FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) 
    ON DELETE CASCADE ON UPDATE CASCADE;

-- =====================================================
-- INDEXES FOR USER_DVA TABLE
-- =====================================================

-- Essential indexes for DVA queries
CREATE INDEX `idx_user_dva_user_id` ON `user_dva`(`user_id`);
CREATE INDEX `idx_user_dva_account_number` ON `user_dva`(`account_number`);
CREATE INDEX `idx_user_dva_bank_code` ON `user_dva`(`bank_code`);
CREATE INDEX `idx_user_dva_status` ON `user_dva`(`status`);
CREATE INDEX `idx_user_dva_is_primary` ON `user_dva`(`is_primary`);
CREATE INDEX `idx_user_dva_is_verified` ON `user_dva`(`is_verified`);
CREATE INDEX `idx_user_dva_paystack_dva_id` ON `user_dva`(`paystack_dva_id`);
CREATE INDEX `idx_user_dva_paystack_customer_id` ON `user_dva`(`paystack_customer_id`);
CREATE INDEX `idx_user_dva_created_at` ON `user_dva`(`created_at`);
CREATE INDEX `idx_user_dva_deleted_at` ON `user_dva`(`deleted_at`);

-- Composite indexes for common queries
CREATE INDEX `idx_user_dva_user_status` ON `user_dva`(`user_id`, `status`);
CREATE INDEX `idx_user_dva_user_primary` ON `user_dva`(`user_id`, `is_primary`);
CREATE INDEX `idx_user_dva_bank_status` ON `user_dva`(`bank_code`, `status`);

-- =====================================================
-- CONSTRAINTS FOR USER_DVA TABLE
-- =====================================================

-- Account number format validation
ALTER TABLE `user_dva` ADD CONSTRAINT `chk_user_dva_account_number_format` 
    CHECK (`account_number` REGEXP '^[0-9]{10,11}$');

-- Bank code validation
ALTER TABLE `user_dva` ADD CONSTRAINT `chk_user_dva_bank_code_format` 
    CHECK (`bank_code` REGEXP '^[0-9]{3}$');

-- Currency validation
ALTER TABLE `user_dva` ADD CONSTRAINT `chk_user_dva_currency_format` 
    CHECK (`currency` REGEXP '^[A-Z]{3}$');

-- Country validation
ALTER TABLE `user_dva` ADD CONSTRAINT `chk_user_dva_country_format` 
    CHECK (`country` REGEXP '^[A-Z]{2}$');

-- Limit validations
ALTER TABLE `user_dva` ADD CONSTRAINT `chk_user_dva_daily_limit` 
    CHECK (`daily_limit` IS NULL OR `daily_limit` > 0);

ALTER TABLE `user_dva` ADD CONSTRAINT `chk_user_dva_monthly_limit` 
    CHECK (`monthly_limit` IS NULL OR `monthly_limit` > 0);

ALTER TABLE `user_dva` ADD CONSTRAINT `chk_user_dva_transaction_limit` 
    CHECK (`transaction_limit` IS NULL OR `transaction_limit` > 0);

ALTER TABLE `user_dva` ADD CONSTRAINT `chk_user_dva_minimum_balance` 
    CHECK (`minimum_balance` IS NULL OR `minimum_balance` >= 0);

ALTER TABLE `user_dva` ADD CONSTRAINT `chk_user_dva_maximum_balance` 
    CHECK (`maximum_balance` IS NULL OR `maximum_balance` > 0);

-- Risk score validation
ALTER TABLE `user_dva` ADD CONSTRAINT `chk_user_dva_risk_score` 
    CHECK (`risk_assessment_score` IS NULL OR (`risk_assessment_score` >= 0 AND `risk_assessment_score` <= 100));

-- Interest rate validation
ALTER TABLE `user_dva` ADD CONSTRAINT `chk_user_dva_interest_rate` 
    CHECK (`interest_rate` IS NULL OR (`interest_rate` >= 0 AND `interest_rate` <= 1));

-- =====================================================
-- UNIQUE CONSTRAINTS
-- =====================================================

-- Ensure one primary account per user
CREATE UNIQUE INDEX `idx_user_dva_user_primary_unique` ON `user_dva`(`user_id`, `is_primary`) 
    WHERE `is_primary` = 1 AND `deleted_at` IS NULL;

-- Ensure unique account numbers per bank
CREATE UNIQUE INDEX `idx_user_dva_account_bank_unique` ON `user_dva`(`account_number`, `bank_code`) 
    WHERE `deleted_at` IS NULL;

-- =====================================================
-- TABLE COMMENT
-- =====================================================

ALTER TABLE `user_dva` COMMENT = 'Dedicated Virtual Accounts (DVA) for users - stores bank account details from Paystack';
