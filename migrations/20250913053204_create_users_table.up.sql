-- Add up migration script here
-- =====================================================
-- CREATE USERS TABLE MIGRATION
-- =====================================================
-- This migration creates the core users table for the fintech application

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
-- BASIC INDEXES FOR USERS TABLE
-- =====================================================

-- Essential indexes for user queries
CREATE INDEX `idx_users_email` ON `users`(`email`);
CREATE INDEX `idx_users_phone` ON `users`(`phone`);
CREATE INDEX `idx_users_kyc_status` ON `users`(`kyc_status`);
CREATE INDEX `idx_users_is_verified` ON `users`(`is_verified`);
CREATE INDEX `idx_users_created_at` ON `users`(`created_at`);
CREATE INDEX `idx_users_deleted_at` ON `users`(`deleted_at`);
CREATE INDEX `idx_users_is_suspended` ON `users`(`is_suspended`);

-- =====================================================
-- BASIC CONSTRAINTS FOR USERS TABLE
-- =====================================================

-- Email format validation
ALTER TABLE `users` ADD CONSTRAINT `chk_users_email_format` 
    CHECK (`email` REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$');

-- Phone number validation (basic)
ALTER TABLE `users` ADD CONSTRAINT `chk_users_phone_format` 
    CHECK (`phone` REGEXP '^[0-9+\\-\\s()]+$');

-- =====================================================
-- TABLE COMMENT
-- =====================================================

ALTER TABLE `users` COMMENT = 'Core user accounts and profile information for fintech application';
