use crate::AppState;
use axum::body::Bytes;
use axum::http::HeaderMap;
use axum::{Json, extract::State, http::StatusCode, response::IntoResponse};
use hmac::{Hmac, Mac};
use serde_json::{Value, json};
use sha2::Sha512;
use std::sync::Arc;
use subtle::Choice;

type HmacSha512 = Hmac<Sha512>;

#[derive(Debug, serde::Deserialize)]
#[allow(non_snake_case)]
pub struct PaystackWebhookEvent {
    pub event: String,
    pub data: serde_json::Value,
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

pub async fn paystack_webhook(
    State(data): State<Arc<AppState>>,
    headers: HeaderMap,
    body: Bytes,
) -> Result<impl IntoResponse, (StatusCode, Json<serde_json::Value>)> {
    let secret = std::env::var("PAYSTACK_SECRET_KEY").unwrap_or_default();
    let sig = headers
        .get("X-Paystack-Signature")
        .and_then(|v| v.to_str().ok())
        .unwrap_or("");

    let mut mac = HmacSha512::new_from_slice(secret.as_bytes()).map_err(|_| {
        (
            StatusCode::INTERNAL_SERVER_ERROR,
            Json(serde_json::json!({"status": "error"})),
        )
    })?;

    mac.update(&body);
    let expected = hex::encode(mac.finalize().into_bytes());

    if !Into::<bool>::into(subtle::ConstantTimeEq::ct_eq(
        sig.as_bytes(),
        expected.as_bytes(),
    )) {
        return Err((
            StatusCode::BAD_REQUEST,
            Json(serde_json::json!({"status": "invalid signature"})),
        ));
    }

    let event: Value = serde_json::from_slice::<Value>(&body).map_err(|_| {
        (
            StatusCode::BAD_REQUEST,
            Json(serde_json::json!({"status": "invalid_json"})),
        )
    })?;
    println!("Paystack webhook event recived {:?}", event);
    if let Some(event_type) = event.get("event").and_then(|v| v.as_str()) {
        println!("Event types: {:?}", event_type);
    }

    if let Some(data) = event.get("data") {
        println!("Data: {:?}", data);
    }

    Ok(Json(serde_json::json!({"status": "ok"})))
}
