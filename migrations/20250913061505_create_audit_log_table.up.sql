-- =====================================================
-- CREATE AUDIT LOG TABLE MIGRATION
-- =====================================================
-- This migration creates the audit log table for tracking all data changes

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

-- Note: No foreign key to users table to avoid circular dependencies
-- The user_id field is for reference only

-- =====================================================
-- INDEXES FOR AUDIT LOG TABLE
-- =====================================================

-- Essential indexes for audit log queries
CREATE INDEX `idx_audit_log_table_record` ON `audit_log`(`table_name`, `record_id`);
CREATE INDEX `idx_audit_log_user_id` ON `audit_log`(`user_id`);
CREATE INDEX `idx_audit_log_created_at` ON `audit_log`(`created_at`);
CREATE INDEX `idx_audit_log_action` ON `audit_log`(`action`);
CREATE INDEX `idx_audit_log_table_name` ON `audit_log`(`table_name`);

-- Composite indexes for common queries
CREATE INDEX `idx_audit_log_table_action_created` ON `audit_log`(`table_name`, `action`, `created_at`);
CREATE INDEX `idx_audit_log_user_created` ON `audit_log`(`user_id`, `created_at`);

-- =====================================================
-- TABLE COMMENT
-- =====================================================

ALTER TABLE `audit_log` COMMENT = 'Audit trail for all data changes';


