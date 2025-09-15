-- =====================================================
-- CREATE PAYMENT METHOD TABLE MIGRATION
-- =====================================================
-- This migration creates the payment method table for user payment methods and cards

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
-- FOREIGN KEY CONSTRAINTS
-- =====================================================

ALTER TABLE `payment_method` 
    ADD CONSTRAINT `payment_method_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

-- =====================================================
-- INDEXES FOR PAYMENT METHOD TABLE
-- =====================================================

-- Essential indexes for payment method queries
CREATE INDEX `idx_payment_method_user_id` ON `payment_method`(`user_id`);
CREATE INDEX `idx_payment_method_type` ON `payment_method`(`payment_type`);
CREATE INDEX `idx_payment_method_is_default` ON `payment_method`(`is_default`);
CREATE INDEX `idx_payment_method_is_active` ON `payment_method`(`is_active`);
CREATE INDEX `idx_payment_method_is_verified` ON `payment_method`(`is_verified`);
CREATE INDEX `idx_payment_method_paystack_customer_id` ON `payment_method`(`paystack_customer_id`);
CREATE INDEX `idx_payment_method_created_at` ON `payment_method`(`created_at`);

-- Composite indexes for common queries
CREATE INDEX `idx_payment_method_user_active` ON `payment_method`(`user_id`, `is_active`);
CREATE INDEX `idx_payment_method_user_default` ON `payment_method`(`user_id`, `is_default`);

-- =====================================================
-- TABLE COMMENT
-- =====================================================

ALTER TABLE `payment_method` COMMENT = 'User payment methods and cards';

-- =====================================================
-- END OF PAYMENT METHOD TABLE MIGRATION
-- =====================================================