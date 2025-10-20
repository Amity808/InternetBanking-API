use std::sync::Arc;

use axum::{Json, extract::State, http::StatusCode, response::IntoResponse};
use bcrypt::{DEFAULT_COST, hash};
use serde_json::json;
use uuid::Uuid;
// use crate::middleware::auth::Claims;

use bcrypt::verify;
use jsonwebtoken::{DecodingKey, EncodingKey, Header, Validation, decode, encode};
use reqwest::Client;
use std::time::{SystemTime, UNIX_EPOCH};

use crate::{
    AppState,
    models::dvamodel::{
        CreateDvaRequest, PaystackBank, PaystackCustomer, PaystackDvaData, PaystackDvaResponse,
        SendDvaRequest, UserDvaModel,
    },
    models::usermodel::{UserLoginModel, UserModel, UserRegisterModel},
    schema::userschema::{Claims, UserPublicProfile},
};

pub async fn create_dva_handler(
    State(data): State<Arc<AppState>>,
    Json(body): Json<CreateDvaRequest>,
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

    // First, we need to create a customer in Paystack
    let customer_data = json!({
        "email": body.email,
        "first_name": body.first_name,
        "last_name": body.last_name,
        "phone": body.phone
    });

    // Create customer first
    let customer_response = client
        .post("https://api.paystack.co/customer")
        .header("Authorization", format!("Bearer {}", paystack_secret))
        .header("Content-Type", "application/json")
        .body(customer_data.to_string())
        .send()
        .await
        .map_err(|e| {
            (
                StatusCode::INTERNAL_SERVER_ERROR,
                Json(json!({
                    "status": "error",
                    "message": format!("Failed to create customer: {:?}", e)
                })),
            )
        })?;

    if !customer_response.status().is_success() {
        let status_code = customer_response.status().as_u16();
        let error_text = customer_response
            .text()
            .await
            .unwrap_or_else(|_| "Unknown error".to_string());
        return Err((
            StatusCode::INTERNAL_SERVER_ERROR,
            Json(json!({
                "status": "error",
                "message": "Failed to create customer",
                "paystack_error": error_text,
                "status_code": status_code
            })),
        ));
    }

    let customer_result: serde_json::Value = customer_response.json().await.map_err(|e| {
        (
            StatusCode::INTERNAL_SERVER_ERROR,
            Json(json!({
                "status": "error",
                "message": "Failed to parse customer response",
                "parse_error": format!("{:?}", e)
            })),
        )
    })?;

    let customer_id = customer_result["data"]["id"].as_u64().ok_or_else(|| {
        (
            StatusCode::INTERNAL_SERVER_ERROR,
            Json(json!({
                "status": "error",
                "message": "Customer ID not found in response"
            })),
        )
    })?;

    // Now create the DVA for the customer
    // For testing, use "test-bank" as preferred_bank
    let dva_data = json!({
        "customer": customer_id,
        "preferred_bank": "test-bank"  // Use test-bank for testing
    });

    let response = client
        .post("https://api.paystack.co/dedicated_account")
        .header("Authorization", format!("Bearer {}", paystack_secret))
        .header("Content-Type", "application/json")
        .body(dva_data.to_string())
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


        println!("response {:?}", &response);
    if !response.status().is_success() {
        let status_code = response.status().as_u16();
        let error_text = response
            .text()
            .await
            .unwrap_or_else(|_| "Unknown error".to_string());

        // Check if it's a business limitation error
        // println!("response {:?}", &response);
        println!("error_text {:?}", &error_text);
        println!("status_code {:?}", &status_code);
        if error_text.contains("Dedicated NUBAN is not available for your business") {
            return Err((
                StatusCode::FORBIDDEN,
                Json(json!({
                    "status": "error",
                    "message": "DVA feature not available for this Paystack account",
                    "details": "Dedicated Virtual Accounts are only available to registered businesses in Nigeria and Ghana that have completed the go-live process. Contact support@paystack.com to request access.",
                    "paystack_error": error_text,
                    "status_code": status_code
                })),
            ));
        }

        return Err((
            StatusCode::INTERNAL_SERVER_ERROR,
            Json(json!({
                "status": "error",
                "message": "Failed to create DVA",
                "paystack_error": error_text,
                "status_code": status_code
            })),
        ));
    }

    let dva_response: serde_json::Value = response.json().await.map_err(|e| {
        (
            StatusCode::INTERNAL_SERVER_ERROR,
            Json(json!({
                "status": "error",
                "message": "Failed to parse Paystack response",
                "parse_error": format!("{:?}", e)
            })),
        )
    })?;

    sqlx::query(
        r#"
        INSERT INTO user_dva (
            id, user_id, account_name, account_number, bank_code, bank_name,
            bank_slug, bank_longcode, currency, country, account_type, status,
            is_primary, is_verified, verification_status, paystack_dva_id,
            paystack_customer_id, created_at, updated_at
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
        "#,
    )
    .bind(&dva_response["data"]["id"])
    .bind(&body.user_id)
    .bind(&dva_response["data"]["account_name"])
    .bind(&dva_response["data"]["account_number"])
    .bind(&dva_response["data"]["bank"]["id"])
    .bind(&dva_response["data"]["bank"]["name"])
    .bind(&dva_response["data"]["bank"]["slug"])
    .bind(&dva_response["data"]["bank"]["longcode"])
    .bind(&dva_response["data"]["bank"]["currency"])
    .bind(&dva_response["data"]["bank"]["country"])
    .bind("savings")
    .bind("active")
    .bind(true)
    .bind(false)
    .bind("pending")
    .bind(&dva_response["data"]["id"])
    .bind(&customer_id)
    .execute(&data.db)
    .await
    .map_err(|e| {
        (
            StatusCode::INTERNAL_SERVER_ERROR,
            Json(json!({
                "status": "error",
                "message": "Failed to save DVA to database"
            })),
        )
    })?;

    Ok(Json(json!({
        "status": "success",
        "message": "Dedicated Virtual Account created successfully",
        "data": {
            "dva_id": dva_response["data"]["id"],
            "account_name": dva_response["data"]["account_name"],
            "account_number": dva_response["data"]["account_number"],
            "bank_name": dva_response["data"]["bank"]["name"],
            "bank_code": dva_response["data"]["bank"]["id"]
        }
    })))
}



