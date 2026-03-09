# Timepay API

Timepay is a robust RESTful backend built in Rust using the [Axum](https://github.com/tokio-rs/axum) web framework and [SQLx](https://github.com/launchbadge/sqlx) for MySQL interactions. 

## Features
- **User Authentication**: Secure user registration.
- **Payment Webhook Integration**: Processes incoming payment webhooks from Paystack.
- **Database Architecture**: Highly optimized MySQL schema structure.
- **Security**: CORS protection, JWT handling, Bcrypt password hashing.

## Prerequisites

Before setting up the API locally, make sure you have the following installed:
- [Rust](https://www.rust-lang.org/tools/install) (latest stable version)
- **MySQL** running locally or via Docker
- Docker and Docker Compose (optional but recommended for database containerization)

## Getting Started

1. **Clone the repository and go to the project directory:**
   ```bash
   cd timepay
   ```

2. **Environment Configuration:**
   Create a `.env` file in the root configuration with your `DATABASE_URL`.
   ```bash
   DATABASE_URL=mysql://root:password@localhost:3306/timepay
   ```

3. **Database Setup:** 
   The application assumes a relational setup. Run your database migrations or apply the provided database schemas (`user-database-schema.sql` / `optimized-fintech-schema.sql`) to your MySQL node securely.
   
4. **Run the API:**
   Start the Axum web server through Cargo.
   ```bash
   cargo run
   ```
   > The server will start successfully at `0.0.0.0:8080`.

## API Endpoints Overview

The API runs on port `8080` by default. Below is a subset of available endpoints mapping exactly to the project structure:

### 1. User Registration
Registers a new user in the system.

**Endpoint:** `POST /api/v1/users/register`

**Request Example:**
```bash
curl -X POST http://localhost:8080/api/v1/users/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "securepassword123",
    "first_name": "John",
    "last_name": "Doe",
    "other_name": "Michael",
    "phone": "+2348012345678",
    "country_code": "NG"
  }'
```

### 2. Paystack Webhook
Receives and handles Paystack webhook payload notifications.

**Endpoint:** `POST /api/v1/webhook/paystack`

**Request Example:**
```bash
curl -X POST http://localhost:8080/api/v1/webhook/paystack \
  -H "Content-Type: application/json" \
  -H "X-Paystack-Signature: your_signature_here" \
  -d '{"event":"charge.success","data":{"reference":"test123"}}'
```

## Project Directory Basics
- `src/main.rs`: Entry point constructing the SQLx MySqlPool and attaching Axum routing with standard CORS layers.
- `src/routes/`: Orchestrates module scopes (e.g., users, webhooks).
- `src/handlers/`: Contains definitions for domain operations logic.
- `src/models/`: Internal struct schemas defined with `serde`.
- `src/middleware/`: Application lifecycle bindings.
