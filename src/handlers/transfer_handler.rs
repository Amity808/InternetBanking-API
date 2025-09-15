use std::sync::Arc;

use axum::{Json, extract::State, http::StatusCode, response::IntoResponse};
use bcrypt::{DEFAULT_COST, hash};
use serde_json::json;
use uuid::Uuid;

use crate::{
    AppState,
    models::transactionsmodel::TransferModel,
    schema::transfer_response::{TransferData, TransferRequest, TransferStatus},
};


pub async fn transfer_handler():