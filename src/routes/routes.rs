use axum::{
    Json, Router,
    response::IntoResponse,
    routing::{get, post},
};
use std::sync::Arc;

use crate::{
    AppState,
    handlers::user_handler::{create_user_handler, login_user_handler},
    handlers::transfer_handler::transfer_handler,
    handlers::webhook_handler::{ paystack_webhook},
};

pub async fn health_check_handler() -> impl IntoResponse {
    const MESSAGE: &str = "API Services";

    let join_response = serde_json::json!({
        "status": "ok",
        "message": MESSAGE
    });
    Json(join_response)
}

pub fn create_router(app_state: Arc<AppState>) -> Router {
    Router::new()
        .route("/api/v1/healthcheck", get(health_check_handler))
        .route("/api/v1/users/register", post(create_user_handler))
        .route("/api/v1/users/login", post(login_user_handler))
        .route("/api/v1/transfer", post(transfer_handler))
        .route("/api/v1/webhook/paystack", post(paystack_webhook))
        .with_state(app_state)
}
