mod handlers;
mod middleware;
mod models;
mod routes;
mod schema;

use axum::Router;
use dotenvy::dotenv;
use std::sync::Arc;
use tokio::net::TcpListener;

use crate::routes::routes::create_router;
use axum::http::{Method, header::CONTENT_TYPE};
use sqlx::mysql::{MySqlPool, MySqlPoolOptions};
use tower_http::cors::{Any, CorsLayer};

pub struct AppState {
    db: MySqlPool,
}

#[tokio::main]
async fn main() {
    dotenv().ok();

    let database_url = std::env::var("DATABASE_URL").expect("DATABASE_URL must set");
    let pool = match MySqlPoolOptions::new()
        .max_connections(10)
        .connect(&database_url)
        .await
    {
        Ok(pool) => {
            println!("Connection to the database is successful!");
            pool
        }

        Err(err) => {
            println!("Failed to connect to the database {err:?}");
            std::process::exit(1)
        }
    };

    let cors = CorsLayer::new()
        .allow_methods([Method::GET, Method::POST])
        .allow_origin(Any)
        .allow_headers([CONTENT_TYPE]);

    let app: Router = create_router(Arc::new(AppState { db: pool.clone() })).layer(cors);

    println!("Database pool created successfully!");

    println!("Server started successfully at 0.0.0.0:8080");

    let listener = TcpListener::bind("0.0.0.0:8080").await.unwrap();
    axum::serve(listener, app.into_make_service())
        .await
        .unwrap();
}
