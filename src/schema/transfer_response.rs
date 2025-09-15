use chrono::{DateTime, Utc};
use serde::{Deserialize, Serialize};

#[derive(Debug, Deserialize, Serialize, sqlx::FromRow)]
#[allow(non_snake_case)]
pub struct TransferModel {
    pub id: String,
    pub user_id: String,
    pub reason: String,
    pub recipient: String,
    pub reference: String,
    pub amount: f64,
    pub source: String,
    pub status: String,
    pub created_at: DateTime<Utc>,
    pub updated_at: DateTime<Utc>,
}


#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct TransferResponse {
    pub status: bool,
    pub message: String,
    pub data: TransferData,
}

#[derive(Debug, Deserialize, Serialize)]
#[allow(non_snake_case)]
pub struct TransferData {
    pub transfersessionid: Vec<String>,
    pub transfertrials: Vec<String>,
    pub domain: String,
    pub amount: i64,
    pub currency: String,
    pub reference: String,
    pub source: String,
    pub source_details: Option<String>,
    pub reason: String,
    pub status: String,
    pub failures: Option<String>,
    pub transfer_code: String,
    pub titan_code: Option<String>,
    pub transferred_at: Option<DateTime<Utc>>,
    pub id: i64,
    pub integration: i64,
    pub request: i64,
    pub recipient: i64,
    pub createdAt: DateTime<Utc>,
    pub updatedAt: DateTime<Utc>,
}

#[derive(Debug, Deserialize, Serialize)]
pub struct TransferErrorResponse {
    pub status: bool,
    pub message: String,
    pub data: Option<TransferData>,
}

// Helper structs for specific transfer operations
#[derive(Debug, Deserialize, Serialize)]
pub struct TransferRequest {
    pub amount: i64,
    pub currency: String,
    pub reason: String,
    pub recipient: i64,
    pub source: String,
}

#[derive(Debug, Deserialize, Serialize)]
pub struct TransferStatus {
    pub status: String,
    pub transfer_code: String,
    pub amount: i64,
    pub currency: String,
    pub reference: String,
}
