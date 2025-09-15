use axum::{
    Json,
    extract::{Request, State},
    http::{HeaderMap, StatusCode},
    middleware::Next,
    response::Response,
};

use crate::models::usermodel::UserModel;
use crate::schema::userschema::UserLoginRequest;

use jsonwebtoken::{DecodingKey, Validation, decode};

use crate::AppState;
use serde::{Deserialize, Serialize};
use serde_json::json;
use std::sync::Arc;

#[derive(Serialize, Deserialize)]
pub struct Claims {
    pub sub: u64,
    pub exp: usize,
    pub iat: usize,
}

#[derive(Clone)]
pub struct AuthenticatedUser {
    pub id: String,
    pub email: String,
    pub full_name: String,
}

fn verify_token(token: &str) -> Result<Claims, Box<dyn std::error::Error>> {
    let secret = "amityclev_secret";
    let token_data = decode::<Claims>(
        token,
        &DecodingKey::from_secret(secret.as_ref()),
        &Validation::default(),
    )?;
    Ok(token_data.claims)
}

pub async fn auth_middleware(
    State(data): State<Arc<AppState>>,
    headers: HeaderMap,
    request: Request,
    next: Next,
) -> Result<Response, (StatusCode, Json<serde_json::Value>)> {
    let auth_header = headers
        .get("Authorization")
        .and_then(|header| header.to_str().ok())
        .ok_or_else(|| {
            (
                StatusCode::UNAUTHORIZED,
                Json(json!({
                    "status": "error",
                    "message": "Missing Authorization header"
                })),
            )
        })?;

    let token = if auth_header.starts_with("Bearer ") {
        &auth_header[7..]
    } else {
        return Err((
            StatusCode::UNAUTHORIZED,
            Json(json!({
                "status": "error",
                "message": "Invalid Authorization header format"
            })),
        ));
    };

    let claim = verify_token(token).map_err(|_| {
        (
            StatusCode::UNAUTHORIZED,
            Json(json!({
                "status": "error",
                "message": "Invalid or expired token"
            })),
        )
    })?;

    let user = sqlx::query_as!(UserModel, r#"SELECT * FROM users WHERE id = ?"#, claim.sub)
        .fetch_optional(&data.db)
        .await
        .map_err(|e| {
            (
                StatusCode::INTERNAL_SERVER_ERROR,
                Json(json!({
                    "status": "error",
                    "message": format!("{:?}", e)
                })),
            )
        })?;

    let user = match user {
        Some(user) => user,
        None => {
            return Err((
                StatusCode::NOT_FOUND,
                Json(json!({
                    "status": "error",
                    "message": "User not found"
                })),
            ));
        }
    };

    let authenticated_user = AuthenticatedUser {
        id: user.id.to_string(),
        email: user.email,
        full_name: format!("{} {}", user.first_name, user.last_name),
    };

    let mut request = request;
    request.extensions_mut().insert(authenticated_user);
    Ok(next.run(request).await)
}

pub fn get_auth_user(request: &Request) -> Option<&AuthenticatedUser> {
    request.extensions().get::<AuthenticatedUser>()
}
