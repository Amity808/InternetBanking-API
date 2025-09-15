use chrono::{DateTime, NaiveDateTime, Utc};
use serde::{Deserialize, Serialize};

#[derive(Debug, Deserialize, Serialize, sqlx::FromRow)]
#[allow(non_snake_case)]
pub struct UserModel {
    pub id: u64,
    pub email: String,
    pub first_name: String,
    pub last_name: String,
    pub other_name: Option<String>,
    pub password_hash: String,
    pub password_salt: String,
    pub phone: String,
    pub country_code: String,
    pub kyc_status: String,
    pub is_verified: i8,
    pub is_email_verified: i8,
    pub is_phone_verified: i8,
    pub gender: Option<String>,
    pub address_line_1: Option<String>,
    pub address_line_2: Option<String>,
    pub city: Option<String>,
    pub state: Option<String>,
    pub postal_code: Option<String>,
    pub country: Option<String>,
    pub is_suspended: i8,
    pub suspension_reason: Option<String>,
    pub suspended_at: Option<NaiveDateTime>,
    pub kyc_level: String,
    pub kyc_verified_at: Option<NaiveDateTime>,
    pub kyc_expires_at: Option<NaiveDateTime>,
    pub business_name: Option<String>,
    pub business_type: String,
    pub business_registration_number: Option<String>,
    pub failed_login_attempts: i32,
    pub last_password_change: Option<NaiveDateTime>,
    pub last_login_at: Option<NaiveDateTime>,
    pub data_retention_until: Option<NaiveDateTime>,
    pub consent_given_at: Option<NaiveDateTime>,
    pub encryption_key_id: Option<String>,
    pub deleted_at: Option<NaiveDateTime>,
    pub created_at: DateTime<Utc>,
    pub updated_at: DateTime<Utc>,
    pub created_by: Option<u64>,
    pub updated_by: Option<u64>,
    pub deleted_by: Option<u64>,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserModelResponse {
    pub id: String,
    pub email: String,
    pub first_name: String,
    pub last_name: String,
    pub other_name: Option<String>,
    pub password_hash: String,
    pub password_salt: String,
    pub phone: String,
    pub country_code: String,
    pub kyc_status: String,
    pub is_verified: i8,
    pub is_email_verified: i8,
    pub is_phone_verified: i8,
    pub gender: String,
    pub address_line_1: String,
    pub address_line_2: String,
    pub city: String,
    pub state: String,
    pub postal_code: String,
    pub country: String,
    pub is_suspended: i8,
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
    pub encryption_key_id: Option<String>,
    pub deleted_at: Option<String>,
    pub created_at: String,
    pub updated_at: String,
    pub created_by: Option<String>,
    pub updated_by: Option<String>,
    pub deleted_by: Option<String>,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserLoginModel {
    pub email: String,
    pub password: String,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserLoginResponseModel {
    pub token: String,
    pub user: UserModelResponse,
    pub expires_in: i32,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserRegisterModel {
    pub email: String,
    pub password: String,
    pub first_name: String,
    pub last_name: String,
    pub other_name: Option<String>,
    pub phone: String,
    pub country_code: String,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserKycDocumentModel {
    pub id: String,
    pub user_id: String,
    pub document_type: String,
    pub document_number: String,
    pub file_path: String,
    pub file_hash: String,
    pub file_size: i32,
    pub mime_type: String,
    pub status: String,
    pub rejection_reason: Option<String>,
    pub verified_by: Option<String>,
    pub verified_at: Option<String>,
    pub expires_at: Option<String>,
    pub created_at: String,
    pub updated_at: String,
    pub created_by: Option<String>,
    pub updated_by: Option<String>,
    pub deleted_by: Option<String>,
    pub deleted_at: Option<String>,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct UserVerificationModel {
    pub id: String,
    pub user_id: String,
    pub verification_type: String,
    pub verification_method: String,
    pub verification_code: String,
    pub verification_token: String,
    pub status: String,
    pub attemps: i32,
    pub max_attemps: i32,
    pub expired_at: String,
    pub created_at: String,
    pub updated_at: String,
    pub created_by: Option<String>,
    pub updated_by: Option<String>,
    pub deleted_by: Option<String>,
    pub deleted_at: Option<String>,
}
