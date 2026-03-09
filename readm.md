e.md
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

  

curl -X POST http://localhost:8080/api/v1/webhook/paystack \
  -H "Content-Type: application/json" \
  -H "X-Paystack-Signature: your_signature_here" \
  -d '{"event":"charge.success","data":{"reference":"test123"}}'