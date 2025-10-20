use axum::{Json, 
extract::State, http::StatusCode, response::IntoResponse};
use serde_json::{Value, json};
use std::sync::Arc;
use crate::AppState;
use axum::extract::RawBody;
use bytes::Bytes;
use hmac::{Hmac, Mac};
use sha2::Sha512;


type HmacSha512 = Hmac<Sha512>;




#[derive(Debug, serde::Deserialize)]
#[allow(non_snake_case)]
pub struct PaystackWebhookEvent {
    pub event: String,
    pub data: serde_json::Value
}


pub async fn paystack_webhook_handler(
    State(data): State<Arc<AppState>>,
    Json(body): Json<PaystackWebhookEvent>,
) -> Result<impl IntoResponse, (StatusCode, Json<serde_json::Value>)> {
    println!("Paystack webhook received: {:?}", body);

    Ok(Json(json!({
        "status": "success",
        "received": body.event
    })))
}

pub async fn paystack