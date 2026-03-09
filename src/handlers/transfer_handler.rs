use std::sync::Arc;

use axum::{Json, extract::State, http::StatusCode, response::IntoResponse};
use bcrypt::{DEFAULT_COST, hash};
use chrono::Utc;
use serde_json::json;
use uuid::Uuid;

use crate::{
    AppState,
    models::transactionsmodel::TransferModel,
    schema::transfer_response::{TransferData, TransferRequest, TransferStatus},
};

use reqwest::Client;

pub async fn transfer_handler(
    State(data): State<Arc<AppState>>,
    Json(body): Json<TransferModel>, // this should be schema
) -> Result<impl IntoResponse, (StatusCode, Json<serde_json::Value>)> {
    let id = uuid::Uuid::new_v4().to_string();

    let client = Client::new();

    let paystack_secret = std::env::var("PAYSTACK_SECRET_KEY").map_err(|_| {
        (
            StatusCode::INTERNAL_SERVER_ERROR,
            Json(json!({
                "status": "error",
                "message": "PAYSTACK_SECRET_KEY is not set"
            })),
        )
    })?;

    let transfer_date = json!({
        "source": body.source,
        "reason": body.reason,
        "recipient": body.recipient,
        "reference": body.reference,
        "amount": (body.amount * 100.0) as i64, // Convert to kobo
    });

    let transfer_response = client
        .post("https://api.paystack.co/transfer")
        .header("Authorization", format!("Bearer {}", paystack_secret))
        .header("Content-Type", "application/json")
        .body(transfer_date.to_string())
        .send()
        .await
        .map_err(|e| {
            (
                StatusCode::INTERNAL_SERVER_ERROR,
                Json(json!({
                    "status": "error",
                    "message": format!("Failed to send request to Paystack: {:?}", e)
                })),
            )
        })?;

    if !transfer_response.status().is_success() {
        let status_code = transfer_response.status().as_u16();
        let error_text = transfer_response
            .text()
            .await
            .unwrap_or_else(|_| "Unknown error".to_string());

        return Err((
            StatusCode::INTERNAL_SERVER_ERROR,
            Json(json!({
                "status": "error",
                "message": "Failed to transfer funds",
                "paystack_error": error_text,
                "status_code": status_code
            })),
        ));
    }

    let transfer_result: serde_json::Value = transfer_response.json().await.map_err(|e| {
        (
            StatusCode::INTERNAL_SERVER_ERROR,
            Json(json!({
                "status": "error",
                "message": "Failed to parse transfer response",
                "parse_error": format!("{:?}", e)
            })),
        )
    })?;

    // Extract data from Paystack response
    let paystack_data = transfer_result["data"].as_object().ok_or_else(|| {
        (
            StatusCode::INTERNAL_SERVER_ERROR,
            Json(json!({
                "status": "error",
                "message": "Invalid response format from Paystack"
            })),
        )
    })?;

    let paystack_id = paystack_data["id"].as_i64().unwrap_or(0);
    let amount = paystack_data["amount"].as_i64().unwrap_or(0) as f64 / 100.0; // Convert from kobo to naira
    let currency = paystack_data["currency"].as_str().unwrap_or("NGN");
    let status = paystack_data["status"].as_str().unwrap_or("pending");
    let reference = paystack_data["reference"].as_str().unwrap_or("");
    let reason = paystack_data["reason"].as_str().unwrap_or("");
    let transfer_code = paystack_data["transfer_code"].as_str().unwrap_or("");
    let transferred_at = paystack_data["transferred_at"]
        .as_str()
        .and_then(|s| chrono::DateTime::parse_from_rfc3339(s).ok())
        .map(|dt| dt.with_timezone(&Utc));

    // Insert into database
    let result = sqlx::query(
        r#"
        INSERT INTO transactions (
            user_id, amount, currency, status, transaction_type, transaction_category, 
            metadata, reference, external_reference, processed_at, created_at, updated_at
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        "#,
    )
    .bind(&body.user_id)
    .bind(amount)
    .bind(currency)
    .bind(status)
    .bind("transfer")
    .bind("transfer")
    .bind(json!({
        "paystack_id": paystack_id,
        "transfer_code": transfer_code,
        "reason": reason,
        "recipient": paystack_data["recipient"].as_i64().unwrap_or(0),
        "integration": paystack_data["integration"].as_i64().unwrap_or(0),
        "request": paystack_data["request"].as_i64().unwrap_or(0)
    }))
    .bind(reference)
    .bind(transfer_code)
    .bind(transferred_at)
    .bind(Utc::now())
    .bind(Utc::now())
    .execute(&data.db)
    .await
    .map_err(|e| {
        (
            StatusCode::INTERNAL_SERVER_ERROR,
            Json(json!({
                "status": "error",
                "message": "Failed to save transaction to database",
                "error": format!("{:?}", e)
            })),
        )
    })?;

    Ok(Json(json!({
        "status": "success",
        "message": "Transfer successful",
        "data": {
            "transaction_id": result.last_insert_id(),
            "paystack_reference": reference,
            "transfer_code": transfer_code,
            "amount": amount,
            "currency": currency,
            "status": status
        }
    })))
}
