-- =====================================================
-- USER-RELATED DATABASE SCHEMA
-- =====================================================
-- Complete user management system for fintech applications
-- Includes: Users, Verification, Sessions, KYC, and related components

-- =====================================================
-- USERS TABLE (Core User Data)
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
-- USER VERIFICATION TABLE (Email, Phone, Identity Verification)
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
-- USER SESSION TABLE (Authentication & Session Management)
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
-- KYC DOCUMENT TABLE (Know Your Customer Documents)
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
-- USER PROFILE TABLE (Extended User Information)
-- =====================================================
CREATE TABLE `user_profile`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT UNSIGNED NOT NULL UNIQUE,
    `date_of_birth` DATE NULL,
    `nationality` VARCHAR(100) NULL,
    `occupation` VARCHAR(255) NULL,
    `employer_name` VARCHAR(255) NULL,
    `annual_income` DECIMAL(15, 2) NULL,
    `source_of_funds` ENUM('salary', 'business', 'investment', 'inheritance', 'other') NULL,
    `risk_tolerance` ENUM('low', 'medium', 'high') NULL,
    `investment_experience` ENUM('beginner', 'intermediate', 'advanced', 'expert') NULL,
    `preferred_contact_method` ENUM('email', 'phone', 'sms', 'whatsapp') NOT NULL DEFAULT 'email',
    `marketing_consent` TINYINT(1) NOT NULL DEFAULT 0,
    `newsletter_subscription` TINYINT(1) NOT NULL DEFAULT 0,
    `language_preference` VARCHAR(10) NOT NULL DEFAULT 'en',
    `timezone` VARCHAR(50) NOT NULL DEFAULT 'UTC',
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `created_by` BIGINT UNSIGNED NULL,
    `updated_by` BIGINT UNSIGNED NULL
);

-- =====================================================
-- USER PREFERENCES TABLE (User Settings & Preferences)
-- =====================================================
CREATE TABLE `user_preferences`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT UNSIGNED NOT NULL UNIQUE,
    `email_notifications` TINYINT(1) NOT NULL DEFAULT 1,
    `sms_notifications` TINYINT(1) NOT NULL DEFAULT 1,
    `push_notifications` TINYINT(1) NOT NULL DEFAULT 1,
    `transaction_alerts` TINYINT(1) NOT NULL DEFAULT 1,
    `security_alerts` TINYINT(1) NOT NULL DEFAULT 1,
    `marketing_emails` TINYINT(1) NOT NULL DEFAULT 0,
    `two_factor_auth` TINYINT(1) NOT NULL DEFAULT 0,
    `biometric_auth` TINYINT(1) NOT NULL DEFAULT 0,
    `session_timeout` INT NOT NULL DEFAULT 30, -- minutes
    `currency_preference` VARCHAR(3) NOT NULL DEFAULT 'NGN',
    `date_format` VARCHAR(20) NOT NULL DEFAULT 'YYYY-MM-DD',
    `time_format` ENUM('12h', '24h') NOT NULL DEFAULT '24h',
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `created_by` BIGINT UNSIGNED NULL,
    `updated_by` BIGINT UNSIGNED NULL
);

-- =====================================================
-- USER ADDRESS TABLE (Multiple Addresses Support)
-- =====================================================
CREATE TABLE `user_address`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT UNSIGNED NOT NULL,
    `address_type` ENUM('home', 'work', 'billing', 'shipping', 'other') NOT NULL DEFAULT 'home',
    `address_line_1` VARCHAR(255) NOT NULL,
    `address_line_2` VARCHAR(255) NULL,
    `city` VARCHAR(100) NOT NULL,
    `state` VARCHAR(100) NOT NULL,
    `postal_code` VARCHAR(20) NOT NULL,
    `country` VARCHAR(100) NOT NULL,
    `is_primary` TINYINT(1) NOT NULL DEFAULT 0,
    `is_verified` TINYINT(1) NOT NULL DEFAULT 0,
    `verification_date` DATETIME NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `created_by` BIGINT UNSIGNED NULL,
    `updated_by` BIGINT UNSIGNED NULL
);

-- =====================================================
-- USER LOGIN HISTORY TABLE (Security & Audit)
-- =====================================================
CREATE TABLE `user_login_history`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT UNSIGNED NOT NULL,
    `login_type` ENUM('password', 'otp', 'biometric', 'social') NOT NULL,
    `ip_address` VARCHAR(45) NOT NULL,
    `user_agent` TEXT NULL,
    `device_fingerprint` VARCHAR(255) NULL,
    `location` VARCHAR(255) NULL,
    `is_successful` TINYINT(1) NOT NULL,
    `failure_reason` VARCHAR(255) NULL,
    `session_id` BIGINT UNSIGNED NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- USER SECURITY QUESTIONS TABLE (Account Recovery)
-- =====================================================
CREATE TABLE `user_security_questions`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `user_id` BIGINT UNSIGNED NOT NULL,
    `question` VARCHAR(500) NOT NULL,
    `answer_hash` VARCHAR(255) NOT NULL,
    `is_active` TINYINT(1) NOT NULL DEFAULT 1,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `created_by` BIGINT UNSIGNED NULL,
    `updated_by` BIGINT UNSIGNED NULL
);

-- =====================================================
-- FOREIGN KEY CONSTRAINTS
-- =====================================================

-- User verification foreign keys
ALTER TABLE `user_verification` 
    ADD CONSTRAINT `user_verification_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

-- User session foreign keys
ALTER TABLE `user_session` 
    ADD CONSTRAINT `user_session_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

-- KYC document foreign keys
ALTER TABLE `kyc_document` 
    ADD CONSTRAINT `kyc_document_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

-- User profile foreign keys
ALTER TABLE `user_profile` 
    ADD CONSTRAINT `user_profile_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

-- User preferences foreign keys
ALTER TABLE `user_preferences` 
    ADD CONSTRAINT `user_preferences_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

-- User address foreign keys
ALTER TABLE `user_address` 
    ADD CONSTRAINT `user_address_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

-- User login history foreign keys
ALTER TABLE `user_login_history` 
    ADD CONSTRAINT `user_login_history_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

ALTER TABLE `user_login_history` 
    ADD CONSTRAINT `user_login_history_session_id_foreign` 
    FOREIGN KEY(`session_id`) REFERENCES `user_session`(`id`) ON DELETE SET NULL;

-- User security questions foreign keys
ALTER TABLE `user_security_questions` 
    ADD CONSTRAINT `user_security_questions_user_id_foreign` 
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE;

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
CREATE INDEX `idx_users_is_suspended` ON `users`(`is_suspended`);
CREATE INDEX `idx_users_country_code` ON `users`(`country_code`);

-- User verification indexes
CREATE INDEX `idx_user_verification_user_id` ON `user_verification`(`user_id`);
CREATE INDEX `idx_user_verification_type` ON `user_verification`(`verification_type`);
CREATE INDEX `idx_user_verification_status` ON `user_verification`(`status`);
CREATE INDEX `idx_user_verification_code` ON `user_verification`(`verification_code`);
CREATE INDEX `idx_user_verification_token` ON `user_verification`(`verification_token`);
CREATE INDEX `idx_user_verification_expires_at` ON `user_verification`(`expires_at`);

-- User session indexes
CREATE INDEX `idx_user_session_user_id` ON `user_session`(`user_id`);
CREATE INDEX `idx_user_session_token` ON `user_session`(`session_token`);
CREATE INDEX `idx_user_session_refresh_token` ON `user_session`(`refresh_token`);
CREATE INDEX `idx_user_session_is_active` ON `user_session`(`is_active`);
CREATE INDEX `idx_user_session_expires_at` ON `user_session`(`expires_at`);
CREATE INDEX `idx_user_session_last_activity` ON `user_session`(`last_activity_at`);

-- KYC document indexes
CREATE INDEX `idx_kyc_document_user_id` ON `kyc_document`(`user_id`);
CREATE INDEX `idx_kyc_document_type` ON `kyc_document`(`document_type`);
CREATE INDEX `idx_kyc_document_status` ON `kyc_document`(`status`);
CREATE INDEX `idx_kyc_document_verified` ON `kyc_document`(`verified`);
CREATE INDEX `idx_kyc_document_expires_at` ON `kyc_document`(`expires_at`);

-- User profile indexes
CREATE INDEX `idx_user_profile_user_id` ON `user_profile`(`user_id`);
CREATE INDEX `idx_user_profile_nationality` ON `user_profile`(`nationality`);
CREATE INDEX `idx_user_profile_occupation` ON `user_profile`(`occupation`);

-- User preferences indexes
CREATE INDEX `idx_user_preferences_user_id` ON `user_preferences`(`user_id`);
CREATE INDEX `idx_user_preferences_currency` ON `user_preferences`(`currency_preference`);

-- User address indexes
CREATE INDEX `idx_user_address_user_id` ON `user_address`(`user_id`);
CREATE INDEX `idx_user_address_type` ON `user_address`(`address_type`);
CREATE INDEX `idx_user_address_is_primary` ON `user_address`(`is_primary`);
CREATE INDEX `idx_user_address_country` ON `user_address`(`country`);

-- User login history indexes
CREATE INDEX `idx_user_login_history_user_id` ON `user_login_history`(`user_id`);
CREATE INDEX `idx_user_login_history_created_at` ON `user_login_history`(`created_at`);
CREATE INDEX `idx_user_login_history_is_successful` ON `user_login_history`(`is_successful`);
CREATE INDEX `idx_user_login_history_ip_address` ON `user_login_history`(`ip_address`);

-- User security questions indexes
CREATE INDEX `idx_user_security_questions_user_id` ON `user_security_questions`(`user_id`);
CREATE INDEX `idx_user_security_questions_is_active` ON `user_security_questions`(`is_active`);

-- Composite indexes for common queries
CREATE INDEX `idx_users_kyc_status_created` ON `users`(`kyc_status`, `created_at`);
CREATE INDEX `idx_users_verified_suspended` ON `users`(`is_verified`, `is_suspended`);
CREATE INDEX `idx_user_verification_user_type_status` ON `user_verification`(`user_id`, `verification_type`, `status`);
CREATE INDEX `idx_user_session_user_active` ON `user_session`(`user_id`, `is_active`);

-- =====================================================
-- CHECK CONSTRAINTS
-- =====================================================

-- Email format validation
ALTER TABLE `users` ADD CONSTRAINT `chk_users_email_format` 
    CHECK (`email` REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$');

-- Phone number validation (basic)
ALTER TABLE `users` ADD CONSTRAINT `chk_users_phone_format` 
    CHECK (`phone` REGEXP '^[0-9+\\-\\s()]+$');

-- Date of birth validation (must be in the past)
ALTER TABLE `user_profile` ADD CONSTRAINT `chk_user_profile_dob_past` 
    CHECK (`date_of_birth` IS NULL OR `date_of_birth` < CURDATE());

-- Annual income validation (must be positive)
ALTER TABLE `user_profile` ADD CONSTRAINT `chk_user_profile_income_positive` 
    CHECK (`annual_income` IS NULL OR `annual_income` > 0);

-- Session timeout validation (must be between 5 and 480 minutes)
ALTER TABLE `user_preferences` ADD CONSTRAINT `chk_user_preferences_session_timeout` 
    CHECK (`session_timeout` >= 5 AND `session_timeout` <= 480);

-- =====================================================
-- VIEWS FOR COMMON USER QUERIES
-- =====================================================

-- Active users view (non-suspended, non-deleted)
CREATE VIEW `active_users` AS
SELECT 
    u.id,
    u.email,
    u.first_name,
    u.last_name,
    u.phone,
    u.kyc_status,
    u.is_verified,
    u.kyc_level,
    u.created_at,
    u.last_login_at
FROM `users` u
WHERE u.deleted_at IS NULL 
    AND u.is_suspended = 0;

-- User verification status view
CREATE VIEW `user_verification_status` AS
SELECT 
    u.id,
    u.email,
    u.is_email_verified,
    u.is_phone_verified,
    u.kyc_status,
    COUNT(DISTINCT uv.id) as total_verifications,
    COUNT(DISTINCT CASE WHEN uv.status = 'verified' THEN uv.id END) as verified_count
FROM `users` u
LEFT JOIN `user_verification` uv ON u.id = uv.user_id
WHERE u.deleted_at IS NULL
GROUP BY u.id, u.email, u.is_email_verified, u.is_phone_verified, u.kyc_status;

-- User session summary view
CREATE VIEW `user_session_summary` AS
SELECT 
    u.id,
    u.email,
    COUNT(us.id) as total_sessions,
    COUNT(CASE WHEN us.is_active = 1 THEN us.id END) as active_sessions,
    MAX(us.last_activity_at) as last_activity
FROM `users` u
LEFT JOIN `user_session` us ON u.id = us.user_id
WHERE u.deleted_at IS NULL
GROUP BY u.id, u.email;

-- User profile complete view
CREATE VIEW `user_profile_complete` AS
SELECT 
    u.id,
    u.email,
    u.first_name,
    u.last_name,
    u.phone,
    u.kyc_status,
    up.date_of_birth,
    up.nationality,
    up.occupation,
    up.annual_income,
    up.risk_tolerance,
    COUNT(DISTINCT ua.id) as address_count,
    COUNT(DISTINCT kd.id) as kyc_documents
FROM `users` u
LEFT JOIN `user_profile` up ON u.id = up.user_id
LEFT JOIN `user_address` ua ON u.id = ua.user_id
LEFT JOIN `kyc_document` kd ON u.id = kd.user_id
WHERE u.deleted_at IS NULL
GROUP BY u.id, u.email, u.first_name, u.last_name, u.phone, u.kyc_status, 
         up.date_of_birth, up.nationality, up.occupation, up.annual_income, up.risk_tolerance;

-- =====================================================
-- STORED PROCEDURES FOR USER MANAGEMENT
-- =====================================================

-- Procedure to create a new user
DELIMITER $$
CREATE PROCEDURE `CreateUser`(
    IN p_email VARCHAR(255),
    IN p_first_name VARCHAR(255),
    IN p_last_name VARCHAR(255),
    IN p_password_hash VARCHAR(255),
    IN p_password_salt VARCHAR(255),
    IN p_phone VARCHAR(20),
    IN p_country_code VARCHAR(5),
    IN p_created_by BIGINT UNSIGNED,
    OUT p_user_id BIGINT UNSIGNED
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    
    START TRANSACTION;
    
    INSERT INTO `users` (
        email, first_name, last_name, password_hash, password_salt,
        phone, country_code, created_by
    ) VALUES (
        p_email, p_first_name, p_last_name, p_password_hash, p_password_salt,
        p_phone, p_country_code, p_created_by
    );
    
    SET p_user_id = LAST_INSERT_ID();
    
    -- Create default user profile
    INSERT INTO `user_profile` (user_id, created_by) VALUES (p_user_id, p_created_by);
    
    -- Create default user preferences
    INSERT INTO `user_preferences` (user_id, created_by) VALUES (p_user_id, p_created_by);
    
    COMMIT;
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

-- Procedure to suspend/unsuspend user
DELIMITER $$
CREATE PROCEDURE `ToggleUserSuspension`(
    IN p_user_id BIGINT UNSIGNED,
    IN p_is_suspended TINYINT(1),
    IN p_suspension_reason TEXT,
    IN p_updated_by BIGINT UNSIGNED
)
BEGIN
    UPDATE `users` 
    SET 
        is_suspended = p_is_suspended,
        suspension_reason = p_suspension_reason,
        suspended_at = CASE WHEN p_is_suspended = 1 THEN NOW() ELSE NULL END,
        updated_by = p_updated_by,
        updated_at = NOW()
    WHERE id = p_user_id;
    
    -- Deactivate all user sessions if suspending
    IF p_is_suspended = 1 THEN
        UPDATE `user_session` 
        SET is_active = 0, updated_at = NOW() 
        WHERE user_id = p_user_id AND is_active = 1;
    END IF;
END$$
DELIMITER ;

-- Procedure to get user with all related data
DELIMITER $$
CREATE PROCEDURE `GetUserComplete`(
    IN p_user_id BIGINT UNSIGNED
)
BEGIN
    SELECT 
        u.*,
        up.date_of_birth,
        up.nationality,
        up.occupation,
        up.annual_income,
        up.risk_tolerance,
        pref.currency_preference,
        pref.two_factor_auth,
        pref.biometric_auth
    FROM `users` u
    LEFT JOIN `user_profile` up ON u.id = up.user_id
    LEFT JOIN `user_preferences` pref ON u.id = pref.user_id
    WHERE u.id = p_user_id AND u.deleted_at IS NULL;
END$$
DELIMITER ;

-- Procedure to clean up expired sessions
DELIMITER $$
CREATE PROCEDURE `CleanupExpiredSessions`()
BEGIN
    UPDATE `user_session` 
    SET is_active = 0, updated_at = NOW() 
    WHERE expires_at < NOW() AND is_active = 1;
    
    SELECT ROW_COUNT() as sessions_deactivated;
END$$
DELIMITER ;

-- Procedure to get user login history
DELIMITER $$
CREATE PROCEDURE `GetUserLoginHistory`(
    IN p_user_id BIGINT UNSIGNED,
    IN p_limit INT DEFAULT 50,
    IN p_offset INT DEFAULT 0
)
BEGIN
    SELECT 
        id,
        login_type,
        ip_address,
        user_agent,
        location,
        is_successful,
        failure_reason,
        created_at
    FROM `user_login_history`
    WHERE user_id = p_user_id
    ORDER BY created_at DESC
    LIMIT p_limit OFFSET p_offset;
END$$
DELIMITER ;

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

DELIMITER ;

-- =====================================================
-- COMMENTS AND DOCUMENTATION
-- =====================================================

-- Table comments
ALTER TABLE `users` COMMENT = 'Core user accounts and profile information';
ALTER TABLE `user_verification` COMMENT = 'User verification codes and tokens for email, phone, identity verification';
ALTER TABLE `user_session` COMMENT = 'Active user sessions and authentication tokens';
ALTER TABLE `kyc_document` COMMENT = 'KYC documents and verification status for compliance';
ALTER TABLE `user_profile` COMMENT = 'Extended user profile information and preferences';
ALTER TABLE `user_preferences` COMMENT = 'User settings and notification preferences';
ALTER TABLE `user_address` COMMENT = 'Multiple user addresses (home, work, billing, etc.)';
ALTER TABLE `user_login_history` COMMENT = 'User login history for security and audit purposes';
ALTER TABLE `user_security_questions` COMMENT = 'Security questions for account recovery';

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
-- END OF USER DATABASE SCHEMA
-- =====================================================
