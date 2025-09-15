CREATE TABLE `users`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `email` VARCHAR(255) NOT NULL,
    `first_name` VARCHAR(255) NOT NULL,
    `last_name` VARCHAR(255) NOT NULL,
    `other_name` VARCHAR(255) NOT NULL,
    `password_hash` VARCHAR(255) NOT NULL,
    `phone` VARCHAR(255) NOT NULL,
    `country_code` VARCHAR(255) NOT NULL,
    `kyc_status` ENUM('in_review', 'verified', 'rejected') NOT NULL DEFAULT 'pending',
    `is_verified` TINYINT NOT NULL,
    `gender` ENUM(
        'male',
        'female',
        'other',
        'prefer_not_to_say'
    ) NOT NULL,
    `address_line_1` VARCHAR(255) NOT NULL,
    `address_line_2` BIGINT NOT NULL,
    `is_suspended` TINYINT NOT NULL,
    `suspension_reason` TEXT NOT NULL,
    `kyc_level` ENUM('basic', 'enhance', 'premium') NOT NULL DEFAULT 'basic',
    `kyc_verified_at` DATETIME NOT NULL,
    `business_name` VARCHAR(255) NOT NULL,
    `business_type` ENUM(
        'individual',
        'sole_proprietorship',
        'partnership',
        'corporation',
        'llc'
    ) NOT NULL DEFAULT 'individual',
    `business_registration_number` VARCHAR(255) NOT NULL,
    `delected_at` DATETIME NOT NULL,
    `created_at` TIMESTAMP NOT NULL,
    `updated_at` TIMESTAMP NOT NULL
);
CREATE TABLE `user_verification`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT NOT NULL,
    `verification_type` ENUM(
        'email',
        'phone',
        'identity',
        'address',
        'business'
    ) NOT NULL,
    `verification_method` ENUM(
        'otp',
        'document',
        'biometric',
        'manual'
    ) NOT NULL,
    `verifrication_code` VARCHAR(255) NOT NULL,
    `varification_token` VARCHAR(255) NOT NULL,
    `status` ENUM(
        'pending',
        'verified',
        'failsed',
        'expired'
    ) NOT NULL DEFAULT 'pending',
    `attemps` INT NOT NULL,
    `max_attemprs` INT NOT NULL DEFAULT '3',
    `expired_at` TIMESTAMP NOT NULL,
    `created_at` TIMESTAMP NOT NULL
);
CREATE TABLE `user_session`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT NOT NULL,
    `session_token` VARCHAR(255) NOT NULL,
    `refresh_token` VARCHAR(255) NOT NULL,
    `device_info` JSON NOT NULL,
    `ip_address` LINESTRING NOT NULL,
    `user_agent` TEXT NOT NULL,
    `is_active` TINYINT NOT NULL,
    `expires_at` TIMESTAMP NOT NULL,
    `created_at` TIMESTAMP NOT NULL
);
CREATE TABLE `kyc_document`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT NOT NULL,
    `document_type` ENUM(
        'national_id',
        'passport',
        'drivers_license',
        'utility_bill',
        'bank_statement',
        'business_registeration'
    ) NOT NULL,
    `document_number` VARCHAR(255) NOT NULL,
    `file_path` VARCHAR(255) NOT NULL,
    `file_hash` VARCHAR(255) NOT NULL,
    `status` ENUM('pending', 'approved', 'rejected') NOT NULL DEFAULT 'pending',
    `rejection_reason` TEXT NOT NULL,
    `verified` BIGINT NOT NULL,
    `verified_by` TIMESTAMP NOT NULL,
    `created_at` TIMESTAMP NOT NULL
);
CREATE TABLE `payment_method`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT NOT NULL,
    `paystack_customer_id` VARCHAR(255) NOT NULL,
    `paystack_authorization` VARCHAR(255) NOT NULL,
    `card_type` ENUM(
        'visa',
        'mastercard',
        'verve',
        'amex',
        'discover'
    ) NOT NULL DEFAULT 'visa',
    `last_four_digits` VARCHAR(255) NOT NULL,
    `expiry_month` INT NOT NULL,
    `expiry_year` INT NOT NULL,
    `bank_bank` VARCHAR(255) NOT NULL,
    `bank_code` VARCHAR(255) NOT NULL,
    `account_number` VARCHAR(255) NOT NULL,
    `account_name` VARCHAR(255) NOT NULL,
    `payment_type` ENUM(
        'card',
        'bank_transfer',
        'mobile_money',
        'ussd'
    ) NOT NULL,
    `is_default` TINYINT NOT NULL,
    `is_active` TINYINT NOT NULL,
    `created_at` TIMESTAMP NOT NULL,
    `updated_at` TIMESTAMP NOT NULL
);
CREATE TABLE `transactions`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT NOT NULL,
    `payment_method_id` BIGINT NOT NULL,
    `paystack_reference` VARCHAR(255) NOT NULL,
    `paystack_transaction_id` VARCHAR(255) NOT NULL,
    `paystack_transaction_authorization_code` VARCHAR(255) NOT NULL,
    `amount` DECIMAL(8, 2) NOT NULL,
    `currency` VARCHAR(255) NOT NULL,
    `description` TEXT NOT NULL,
    `status` ENUM(
        'pending',
        'success',
        'failed',
        'cancelled',
        'reversed'
    ) NOT NULL,
    `fee` DECIMAL(8, 2) NOT NULL,
    `net_amount` DECIMAL(8, 2) NOT NULL,
    `exchange_rate` DECIMAL(8, 2) NOT NULL,
    `transaction_type` ENUM(
        'payment',
        'refund',
        'chargeback',
        'reversal',
        'transfer'
    ) NOT NULL,
    `transaction_category` ENUM(
        'purchase',
        'subscription',
        'transfer',
        'withdrawal',
        'deposit'
    ) NOT NULL DEFAULT 'purchase',
    `metadata` JSON NOT NULL,
    `customer_email` VARCHAR(255) NOT NULL,
    `customer` VARCHAR(255) NOT NULL,
    `created_at` TIMESTAMP NOT NULL,
    `updated_at` TIMESTAMP NOT NULL,
    `processed_at` TIMESTAMP NOT NULL
);
ALTER TABLE
    `transactions` ADD UNIQUE `transactions_paystack_reference_unique`(`paystack_reference`);
ALTER TABLE
    `payment_method` ADD CONSTRAINT `payment_method_user_id_foreign` FOREIGN KEY(`user_id`) REFERENCES `users`(`id`);
ALTER TABLE
    `transactions` ADD CONSTRAINT `transactions_user_id_foreign` FOREIGN KEY(`user_id`) REFERENCES `users`(`id`);
ALTER TABLE
    `user_session` ADD CONSTRAINT `user_session_user_id_foreign` FOREIGN KEY(`user_id`) REFERENCES `users`(`id`);
ALTER TABLE
    `kyc_document` ADD CONSTRAINT `kyc_document_user_id_foreign` FOREIGN KEY(`user_id`) REFERENCES `users`(`id`);
ALTER TABLE
    `user_verification` ADD CONSTRAINT `user_verification_user_id_foreign` FOREIGN KEY(`user_id`) REFERENCES `users`(`id`);
ALTER TABLE
    `transactions` ADD CONSTRAINT `transactions_payment_method_id_foreign` FOREIGN KEY(`payment_method_id`) REFERENCES `payment_method`(`id`);