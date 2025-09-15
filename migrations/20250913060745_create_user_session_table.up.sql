-- =====================================================
-- CREATE USER SESSION TABLE MIGRATION
-- =====================================================
-- This migration creates the user session table for authentication and session management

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
-- FOREIGN KEY CONSTRAINTS
-- =====================================================

ALTER TABLE `user_session` 
    ADD CONSTRAINT `user_session_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

-- =====================================================
-- INDEXES FOR USER SESSION TABLE
-- =====================================================

-- Essential indexes for session queries
CREATE INDEX `idx_user_session_user_id` ON `user_session`(`user_id`);
CREATE INDEX `idx_user_session_token` ON `user_session`(`session_token`);
CREATE INDEX `idx_user_session_refresh_token` ON `user_session`(`refresh_token`);
CREATE INDEX `idx_user_session_is_active` ON `user_session`(`is_active`);
CREATE INDEX `idx_user_session_expires_at` ON `user_session`(`expires_at`);
CREATE INDEX `idx_user_session_last_activity` ON `user_session`(`last_activity_at`);

-- Composite indexes for common queries
CREATE INDEX `idx_user_session_user_active` ON `user_session`(`user_id`, `is_active`);

-- =====================================================
-- TABLE COMMENT
-- =====================================================

ALTER TABLE `user_session` COMMENT = 'Active user sessions and authentication tokens';

-- =====================================================
-- END OF USER SESSION TABLE MIGRATION
-- =====================================================