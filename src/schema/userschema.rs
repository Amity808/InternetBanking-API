use crate::models::usermodel::{
    UserKycDocumentModel, UserLoginModel, UserLoginResponseModel, UserModel, UserModelResponse,
    UserRegisterModel, UserVerificationModel,
};
use serde::{Deserialize, Serialize};

// ===== SECURE USER PROFILE SCHEMAS =====

// Public profile - safe to return in API responses
#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserPublicProfile {
    pub id: String,
    pub email: String,
    pub first_name: String,
    pub last_name: String,
    pub other_name: Option<String>,
    pub phone: String,
    pub country_code: String,
    pub kyc_status: String,
    pub is_verified: bool,
    pub is_email_verified: bool,
    pub is_phone_verified: bool,
    pub kyc_level: String,
    pub business_name: Option<String>,
    pub business_type: String,
    pub created_at: String,
    pub updated_at: String,
    pub last_login_at: Option<String>,
}

// Minimal profile - for basic operations
#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserMinimalProfile {
    pub id: String,
    pub email: String,
    pub first_name: String,
    pub last_name: String,
    pub kyc_status: String,
    pub is_verified: bool,
}

// Admin profile - for admin operations only
#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserAdminProfile {
    pub id: String,
    pub email: String,
    pub first_name: String,
    pub last_name: String,
    pub other_name: Option<String>,
    pub phone: String,
    pub country_code: String,
    pub kyc_status: String,
    pub is_verified: bool,
    pub is_email_verified: bool,
    pub is_phone_verified: bool,
    pub gender: String,
    pub address_line_1: String,
    pub address_line_2: String,
    pub city: String,
    pub state: String,
    pub postal_code: String,
    pub country: String,
    pub is_suspended: bool,
    pub suspension_reason: Option<String>,
    pub suspended_at: Option<String>,
    pub kyc_level: String,
    pub kyc_verified_at: Option<String>,
    pub kyc_expires_at: Option<String>,
    pub business_name: Option<String>,
    pub business_type: String,
    pub business_registration_number: Option<String>,
    pub failed_login_attempts: i32,
    pub last_password_change: Option<String>,
    pub last_login_at: Option<String>,
    pub data_retention_until: Option<String>,
    pub consent_given_at: Option<String>,
    pub deleted_at: Option<String>,
    pub created_at: String,
    pub updated_at: String,
    pub created_by: Option<String>,
    pub updated_by: Option<String>,
    pub deleted_by: Option<String>,
}

// ===== USER REGISTRATION SCHEMAS =====

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserRegistrationRequest {
    pub email: String,
    pub password: String,
    pub first_name: String,
    pub last_name: String,
    pub other_name: Option<String>,
    pub phone: String,
    pub country_code: String,
    pub business_name: Option<String>,
    pub business_type: Option<String>,
    pub terms_accepted: bool,
    pub privacy_policy_accepted: bool,
    pub marketing_consent: Option<bool>,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserRegistrationResponse {
    pub success: bool,
    pub message: String,
    pub user_id: Option<String>,
    pub verification_required: bool,
    pub verification_method: Option<String>,
}

// ===== USER LOGIN SCHEMAS =====

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserLoginRequest {
    pub email: String,
    pub password: String,
    pub remember_me: Option<bool>,
    pub device_info: Option<DeviceInfo>,
}

#[derive(Serialize, Deserialize)]
pub struct Claims {
    pub sub: u64,
    pub exp: usize,
    pub iat: usize,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct DeviceInfo {
    pub device_id: Option<String>,
    pub device_type: Option<String>, // mobile, desktop, tablet
    pub browser: Option<String>,
    pub os: Option<String>,
    pub ip_address: Option<String>,
    pub user_agent: Option<String>,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserLoginResponse {
    pub name: bool,
    pub email: String,
    pub token: Option<String>,
    pub refresh_token: Option<String>,
    pub expires_in: Option<i32>,
    pub user: Option<UserPublicProfile>,
    pub requires_2fa: Option<bool>,
    pub account_locked: Option<bool>,
    pub lockout_until: Option<String>,
}

// ===== USER PROFILE SCHEMAS =====

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserProfileUpdateRequest {
    pub first_name: Option<String>,
    pub last_name: Option<String>,
    pub other_name: Option<String>,
    pub phone: Option<String>,
    pub country_code: Option<String>,
    pub gender: Option<String>,
    pub address_line_1: Option<String>,
    pub address_line_2: Option<String>,
    pub city: Option<String>,
    pub state: Option<String>,
    pub postal_code: Option<String>,
    pub country: Option<String>,
    pub business_name: Option<String>,
    pub business_type: Option<String>,
    pub business_registration_number: Option<String>,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserProfileResponse {
    pub success: bool,
    pub message: String,
    pub user: Option<UserPublicProfile>,
    pub profile_completeness: Option<i32>,
    pub verification_status: Option<VerificationStatus>,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct VerificationStatus {
    pub email_verified: bool,
    pub phone_verified: bool,
    pub kyc_status: String,
    pub kyc_level: String,
    pub verification_score: Option<i32>,
}

// ===== KYC SCHEMAS =====

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct KycDocumentUploadRequest {
    pub document_type: String, // passport, drivers_license, national_id, utility_bill, bank_statement
    pub document_category: String, // identity, address, income, business
    pub document_number: Option<String>,
    pub file_data: String, // base64 encoded file
    pub file_name: String,
    pub mime_type: String,
    pub file_size: i32,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct KycDocumentUploadResponse {
    pub success: bool,
    pub message: String,
    pub document_id: Option<String>,
    pub verification_status: String,
    pub estimated_verification_time: Option<String>,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct KycStatusResponse {
    pub success: bool,
    pub message: String,
    pub kyc_status: String,
    pub kyc_level: String,
    pub verification_stage: String,
    pub required_documents: Vec<RequiredDocument>,
    pub submitted_documents: Vec<SubmittedDocument>,
    pub verification_score: Option<i32>,
    pub next_steps: Vec<String>,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct RequiredDocument {
    pub document_type: String,
    pub document_category: String,
    pub is_required: bool,
    pub description: String,
    pub accepted_formats: Vec<String>,
    pub max_file_size: i32,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct SubmittedDocument {
    pub document_id: String,
    pub document_type: String,
    pub document_category: String,
    pub status: String,
    pub submitted_at: String,
    pub verified_at: Option<String>,
    pub rejection_reason: Option<String>,
}

// ===== VERIFICATION SCHEMAS =====

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct EmailVerificationRequest {
    pub email: String,
    pub verification_type: String, // registration, password_reset, email_change
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct PhoneVerificationRequest {
    pub phone: String,
    pub country_code: String,
    pub verification_type: String, // registration, phone_change, transaction
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct VerificationCodeRequest {
    pub code: String,
    pub verification_type: String,
    pub token: Option<String>,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct VerificationResponse {
    pub success: bool,
    pub message: String,
    pub verified: bool,
    pub attempts_remaining: Option<i32>,
    pub lockout_until: Option<String>,
    pub next_verification_method: Option<String>,
}

// ===== PASSWORD SCHEMAS =====

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct PasswordChangeRequest {
    pub current_password: String,
    pub new_password: String,
    pub confirm_password: String,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct PasswordResetRequest {
    pub email: String,
    pub reset_type: String, // email, phone
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct PasswordResetConfirmRequest {
    pub token: String,
    pub new_password: String,
    pub confirm_password: String,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct PasswordResponse {
    pub success: bool,
    pub message: String,
    pub password_strength: Option<PasswordStrength>,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct PasswordStrength {
    pub score: i32, // 0-100
    pub feedback: Vec<String>,
    pub requirements_met: Vec<String>,
    pub requirements_missing: Vec<String>,
}

// ===== ACCOUNT MANAGEMENT SCHEMAS =====

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct AccountSuspensionRequest {
    pub user_id: String,
    pub reason: String,
    pub suspension_type: String, // temporary, permanent, review
    pub duration_days: Option<i32>,
    pub notes: Option<String>,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct AccountStatusResponse {
    pub success: bool,
    pub message: String,
    pub account_status: String,
    pub is_suspended: bool,
    pub suspension_reason: Option<String>,
    pub suspended_at: Option<String>,
    pub suspension_until: Option<String>,
    pub can_appeal: bool,
}

// ===== SESSION MANAGEMENT SCHEMAS =====

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct SessionRefreshRequest {
    pub refresh_token: String,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct SessionRefreshResponse {
    pub success: bool,
    pub message: String,
    pub token: Option<String>,
    pub expires_in: Option<i32>,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct LogoutRequest {
    pub logout_all_devices: Option<bool>,
}

// ===== ERROR SCHEMAS =====

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct ErrorResponse {
    pub success: bool,
    pub message: String,
    pub error_code: Option<String>,
    pub error_details: Option<Vec<String>>,
    pub timestamp: String,
    pub request_id: Option<String>,
}

// ===== SUCCESS SCHEMAS =====

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct SuccessResponse {
    pub success: bool,
    pub message: String,
    pub data: Option<serde_json::Value>,
    pub timestamp: String,
    pub request_id: Option<String>,
}

// ===== SECURE RESPONSE SCHEMAS =====

// Generic success response - no sensitive data
#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct SimpleSuccessResponse {
    pub success: bool,
    pub message: String,
}

// Response with minimal user data
#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserMinimalResponse {
    pub success: bool,
    pub message: String,
    pub user: Option<UserMinimalProfile>,
}

// Response with public user data
#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserPublicResponse {
    pub success: bool,
    pub message: String,
    pub user: Option<UserPublicProfile>,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserAdminResponse {
    pub success: bool,
    pub message: String,
    pub user: Option<UserAdminProfile>,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserListResponse {
    pub success: bool,
    pub message: String,
    pub users: Vec<UserMinimalProfile>,
    pub total: i32,
    pub page: i32,
    pub limit: i32,
}
