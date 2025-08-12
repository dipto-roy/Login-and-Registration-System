#!/bin/bash
# Flask Auth API Test Script

BASE_URL="http://127.0.0.1:7000"

echo "🧪 Testing Flask Auth API Endpoints..."
echo "======================================="

# Test 1: Home endpoint
echo "1. Testing Home Endpoint..."
curl -s -X GET "$BASE_URL/" | jq .
echo -e "\n"

# Test 2: Auth test endpoint
echo "2. Testing Auth Test Endpoint..."
curl -s -X GET "$BASE_URL/auth/test" | jq .
echo -e "\n"

# Test 3: Register new user
echo "3. Testing User Registration..."
REGISTER_RESPONSE=$(curl -s -X POST "$BASE_URL/auth/register" \
  -H "Content-Type: application/json" \
  -d '{"email": "testuser@example.com", "password": "TestPassword123"}')
echo "$REGISTER_RESPONSE" | jq .
echo -e "\n"

# Test 4: Login with registered user
echo "4. Testing User Login..."
LOGIN_RESPONSE=$(curl -s -X POST "$BASE_URL/auth/login" \
  -H "Content-Type: application/json" \
  -d '{"email": "testuser@example.com", "password": "TestPassword123"}')
echo "$LOGIN_RESPONSE" | jq .

# Extract token from login response
TOKEN=$(echo "$LOGIN_RESPONSE" | jq -r '.access_token // empty')
echo -e "\nExtracted Token: $TOKEN\n"

if [ -n "$TOKEN" ] && [ "$TOKEN" != "null" ]; then
    # Test 5: Protected route with token
    echo "5. Testing Protected Route..."
    curl -s -X GET "$BASE_URL/auth/protected" \
      -H "Authorization: Bearer $TOKEN" | jq .
    echo -e "\n"

    # Test 6: User profile with token
    echo "6. Testing User Profile..."
    curl -s -X GET "$BASE_URL/auth/profile" \
      -H "Authorization: Bearer $TOKEN" | jq .
    echo -e "\n"
else
    echo "❌ Login failed - cannot test protected routes"
fi

echo "✅ API Test Complete!"
