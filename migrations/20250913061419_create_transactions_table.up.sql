-- =====================================================
-- CREATE TRANSACTIONS TABLE MIGRATION transaction reference is the idemponetity of the transaction
-- =====================================================
-- This migration creates the transactions table for financial transactions and payments

CREATE TABLE `transactions`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT UNSIGNED NOT NULL,
    `payment_method_id` BIGINT UNSIGNED NULL,
    `transaction_reference` VARCHAR(255) NOT NULL UNIQUE, 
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
-- FOREIGN KEY CONSTRAINTS
-- =====================================================

ALTER TABLE `transactions` 
    ADD CONSTRAINT `transactions_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE RESTRICT;

ALTER TABLE `transactions` 
    ADD CONSTRAINT `transactions_payment_method_id_foreign` 
    FOREIGN KEY(`payment_method_id`) REFERENCES `payment_method`(`id`) ON DELETE SET NULL;

-- =====================================================
-- INDEXES FOR TRANSACTIONS TABLE
-- =====================================================

-- Essential indexes for transaction queries
CREATE INDEX `idx_transactions_user_id` ON `transactions`(`user_id`);
CREATE INDEX `idx_transactions_status` ON `transactions`(`status`);
CREATE INDEX `idx_transactions_type` ON `transactions`(`transaction_type`);
CREATE INDEX `idx_transactions_category` ON `transactions`(`transaction_category`);
CREATE INDEX `idx_transactions_created_at` ON `transactions`(`created_at`);
CREATE INDEX `idx_transactions_amount` ON `transactions`(`amount`);
CREATE INDEX `idx_transactions_currency` ON `transactions`(`currency`);
CREATE INDEX `idx_transactions_transaction_reference` ON `transactions`(`transaction_reference`);
CREATE INDEX `idx_transactions_paystack_reference` ON `transactions`(`paystack_reference`);
CREATE INDEX `idx_transactions_payment_method_id` ON `transactions`(`payment_method_id`);

-- Composite indexes for common queries
CREATE INDEX `idx_transactions_user_status_created` ON `transactions`(`user_id`, `status`, `created_at`);
CREATE INDEX `idx_transactions_user_type_created` ON `transactions`(`user_id`, `transaction_type`, `created_at`);

-- =====================================================
-- CHECK CONSTRAINTS
-- =====================================================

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
-- TABLE COMMENT
-- =====================================================

ALTER TABLE `transactions` COMMENT = 'Financial transactions and payments';

-- =====================================================
-- END OF TRANSACTIONS TABLE MIGRATION
-- =====================================================