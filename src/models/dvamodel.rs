use chrono::{DateTime, Utc};
use serde::{Deserialize, Serialize};

#[derive(Debug, Deserialize, Serialize, sqlx::FromRow)]
#[allow(non_snake_case)]
pub struct UserDvaModel {
    pub id: String,
    pub user_id: String,
    pub account_name: String,
    pub account_number: String,
    pub bank_code: String,
    pub bank_name: String,
    pub bank_slug: Option<String>,
    pub bank_longcode: Option<String>,
    pub currency: String,
    pub country: String,
    pub account_type: String,
    pub status: String,
    pub is_primary: bool,
    pub is_verified: bool,
    pub verification_status: String,
    pub paystack_dva_id: Option<u64>,
    pub paystack_customer_id: Option<String>,
    pub daily_limit: Option<f64>,
    pub monthly_limit: Option<f64>,
    pub transaction_limit: Option<f64>,
    pub minimum_balance: Option<f64>,
    pub maximum_balance: Option<f64>,
    pub interest_rate: Option<f64>,
    pub fees_structure: Option<serde_json::Value>,
    pub regulatory_approval: bool,
    pub compliance_approval: bool,
    pub risk_assessment_score: Option<i32>,
    pub risk_level: String,
    pub activation_date: Option<String>,
    pub last_activity_at: Option<String>,
    pub closed_at: Option<String>,
    pub closed_reason: Option<String>,
    pub metadata: Option<serde_json::Value>,
    pub created_at: String,
    pub updated_at: String,
    pub created_by: Option<String>,
    pub updated_by: Option<String>,
    pub deleted_by: Option<String>,
    pub deleted_at: Option<String>,
}

// Request model for creating DVA
#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct CreateDvaRequest {
    pub user_id: String,
    pub email: String,
    pub first_name: String,
    pub middle_name: Option<String>,
    pub last_name: String,
    pub phone: String,
    pub preferred_bank: String,
    pub country: String,
}


#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct SendDvaRequest {
    pub email: String,
    pub first_name: String,
    pub middle_name: Option<String>,
    pub last_name: String,
    pub phone: String,
    pub preferred_bank: String,
    pub country: String,
}

// Response model for DVA operations
#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct DvaResponse {
    pub id: String,
    pub user_id: String,
    pub account_name: String,
    pub account_number: String,
    pub bank_code: String,
    pub bank_name: String,
    pub currency: String,
    pub country: String,
    pub account_type: String,
    pub status: String,
    pub is_primary: bool,
    pub is_verified: bool,
    pub verification_status: String,
    pub daily_limit: Option<f64>,
    pub monthly_limit: Option<f64>,
    pub transaction_limit: Option<f64>,
    pub minimum_balance: Option<f64>,
    pub maximum_balance: Option<f64>,
    pub interest_rate: Option<f64>,
    pub risk_level: String,
    pub activation_date: Option<String>,
    pub last_activity_at: Option<String>,
    pub created_at: String,
    pub updated_at: String,
}

// Paystack API response models
#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct PaystackDvaResponse {
    pub status: bool,
    pub message: String,
    pub data: PaystackDvaData,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct PaystackDvaData {
    pub id: u64,
    pub account_name: String,
    pub account_number: String,
    pub bank: PaystackBank,
    pub customer: PaystackCustomer,
    pub created_at: String,
    pub updated_at: String,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct PaystackBank {
    pub id: u64,
    pub name: String,
    pub slug: String,
    pub code: String,
    pub longcode: String,
    pub gateway: Option<String>,
    pub pay_with_bank: bool,
    pub active: bool,
    pub is_deleted: bool,
    pub country: String,
    pub currency: String,
    pub r#type: String,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct PaystackCustomer {
    pub id: u64,
    pub first_name: Option<String>,
    pub last_name: Option<String>,
    pub email: String,
    pub customer_code: String,
    pub phone: Option<String>,
    pub metadata: Option<serde_json::Value>,
    pub risk_action: Option<String>,
    pub international_format_phone: Option<String>,
}

// Conversion function from UserDvaModel to DvaResponse
impl From<UserDvaModel> for DvaResponse {
    fn from(dva: UserDvaModel) -> Self {
        Self {
            id: dva.id,
            user_id: dva.user_id,
            account_name: dva.account_name,
            account_number: dva.account_number,
            bank_code: dva.bank_code,
            bank_name: dva.bank_name,
            currency: dva.currency,
            country: dva.country,
            account_type: dva.account_type,
            status: dva.status,
            is_primary: dva.is_primary,
            is_verified: dva.is_verified,
            verification_status: dva.verification_status,
            daily_limit: dva.daily_limit,
            monthly_limit: dva.monthly_limit,
            transaction_limit: dva.transaction_limit,
            minimum_balance: dva.minimum_balance,
            maximum_balance: dva.maximum_balance,
            interest_rate: dva.interest_rate,
            risk_level: dva.risk_level,
            activation_date: dva.activation_date,
            last_activity_at: dva.last_activity_at,
            created_at: dva.created_at,
            updated_at: dva.updated_at,
        }
    }
}
