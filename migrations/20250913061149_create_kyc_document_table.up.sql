-- =====================================================
-- CREATE KYC DOCUMENT TABLE MIGRATION
-- =====================================================
-- This migration creates the KYC document table for Know Your Customer compliance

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
-- FOREIGN KEY CONSTRAINTS
-- =====================================================

ALTER TABLE `kyc_document` 
    ADD CONSTRAINT `kyc_document_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

-- =====================================================
-- INDEXES FOR KYC DOCUMENT TABLE
-- =====================================================

-- Essential indexes for KYC document queries
CREATE INDEX `idx_kyc_document_user_id` ON `kyc_document`(`user_id`);
CREATE INDEX `idx_kyc_document_type` ON `kyc_document`(`document_type`);
CREATE INDEX `idx_kyc_document_status` ON `kyc_document`(`status`);
CREATE INDEX `idx_kyc_document_verified` ON `kyc_document`(`verified`);
CREATE INDEX `idx_kyc_document_expires_at` ON `kyc_document`(`expires_at`);
CREATE INDEX `idx_kyc_document_created_at` ON `kyc_document`(`created_at`);

-- Composite indexes for common queries
CREATE INDEX `idx_kyc_document_user_status` ON `kyc_document`(`user_id`, `status`);
CREATE INDEX `idx_kyc_document_user_type` ON `kyc_document`(`user_id`, `document_type`);

-- =====================================================
-- TABLE COMMENT
-- =====================================================

ALTER TABLE `kyc_document` COMMENT = 'KYC documents and verification status for compliance';


