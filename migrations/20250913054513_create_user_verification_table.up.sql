-- Add up migration script here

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
-- FOREIGN KEY CONSTRAINTS
-- =====================================================

ALTER TABLE `user_verification` 
    ADD CONSTRAINT `user_verification_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

-- =====================================================
-- INDEXES FOR USER VERIFICATION TABLE
-- =====================================================

-- Essential indexes for verification queries
CREATE INDEX `idx_user_verification_user_id` ON `user_verification`(`user_id`);
CREATE INDEX `idx_user_verification_type` ON `user_verification`(`verification_type`);
CREATE INDEX `idx_user_verification_status` ON `user_verification`(`status`);
CREATE INDEX `idx_user_verification_code` ON `user_verification`(`verification_code`);
CREATE INDEX `idx_user_verification_token` ON `user_verification`(`verification_token`);
CREATE INDEX `idx_user_verification_expires_at` ON `user_verification`(`expires_at`);

-- Composite indexes for common queries
CREATE INDEX `idx_user_verification_user_type_status` ON `user_verification`(`user_id`, `verification_type`, `status`);

-- =====================================================
-- TABLE COMMENT
-- =====================================================

ALTER TABLE `user_verification` COMMENT = 'User verification codes and tokens for email, phone, identity verification';

-- =====================================================
-- END OF USER VERIFICATION TABLE MIGRATION
-- =====================================================
