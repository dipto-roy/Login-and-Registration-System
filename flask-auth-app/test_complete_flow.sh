#!/bin/bash

echo "🧪 Complete Flask Auth API Test"
echo "================================"

# Configuration
BASE_URL="http://127.0.0.1:3000"
EMAIL="testuser@example.com"
PASSWORD="TestPass123"

echo "📍 Base URL: $BASE_URL"
echo ""

# Step 1: Test server connection
echo "🔄 Step 1: Testing server connection..."
HEALTH_CHECK=$(curl -s -X GET "$BASE_URL/" 2>/dev/null)
if [ $? -ne 0 ]; then
    echo "❌ Server is not running on $BASE_URL"
    echo "Please start the Flask app first with: python3 src/app.py"
    exit 1
fi
echo "✅ Server is running"
echo "$HEALTH_CHECK" | jq '.' 2>/dev/null || echo "$HEALTH_CHECK"
echo ""

# Step 2: Register a new user
echo "📝 Step 2: Registering user..."
REGISTER_RESPONSE=$(curl -s -X POST "$BASE_URL/auth/register" \
  -H "Content-Type: application/json" \
  -d "{\"email\": \"$EMAIL\", \"password\": \"$PASSWORD\"}")

echo "Registration Response:"
echo "$REGISTER_RESPONSE" | jq '.' 2>/dev/null || echo "$REGISTER_RESPONSE"
echo ""

# Step 3: Login to get JWT token
echo "🔐 Step 3: Logging in to get JWT token..."
LOGIN_RESPONSE=$(curl -s -X POST "$BASE_URL/auth/login" \
  -H "Content-Type: application/json" \
  -d "{\"email\": \"$EMAIL\", \"password\": \"$PASSWORD\"}")

echo "Login Response:"
echo "$LOGIN_RESPONSE" | jq '.' 2>/dev/null || echo "$LOGIN_RESPONSE"

# Extract token
TOKEN=$(echo "$LOGIN_RESPONSE" | jq -r '.access_token // empty' 2>/dev/null)

if [ -z "$TOKEN" ] || [ "$TOKEN" = "null" ]; then
    echo "❌ Failed to get token from login response"
    echo "Make sure registration was successful and try again"
    exit 1
fi

echo ""
echo "✅ Token obtained successfully!"
echo "Token (first 30 chars): ${TOKEN:0:30}..."
echo ""

# Step 4: Test protected route - Get user profile
echo "👤 Step 4: Testing user profile (protected route)..."
PROFILE_RESPONSE=$(curl -s -X GET "$BASE_URL/auth/profile" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json")

echo "Profile Response:"
echo "$PROFILE_RESPONSE" | jq '.' 2>/dev/null || echo "$PROFILE_RESPONSE"
echo ""

# Step 5: Get all users (the main test)
echo "👥 Step 5: Getting all users (protected route)..."
USERS_RESPONSE=$(curl -s -X GET "$BASE_URL/auth/users" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json")

echo "All Users Response:"
echo "$USERS_RESPONSE" | jq '.' 2>/dev/null || echo "$USERS_RESPONSE"
echo ""

# Step 6: Test with pagination
echo "📄 Step 6: Testing pagination (page=1, per_page=5)..."
PAGINATED_RESPONSE=$(curl -s -X GET "$BASE_URL/auth/users?page=1&per_page=5" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json")

echo "Paginated Response:"
echo "$PAGINATED_RESPONSE" | jq '.' 2>/dev/null || echo "$PAGINATED_RESPONSE"
echo ""

# Step 7: Test without token (should fail)
echo "🚫 Step 7: Testing without token (should show 'Token is missing')..."
NO_TOKEN_RESPONSE=$(curl -s -X GET "$BASE_URL/auth/users" \
  -H "Content-Type: application/json")

echo "No Token Response:"
echo "$NO_TOKEN_RESPONSE" | jq '.' 2>/dev/null || echo "$NO_TOKEN_RESPONSE"
echo ""

# Step 8: Test with invalid token (should fail)
echo "🚫 Step 8: Testing with invalid token..."
INVALID_TOKEN_RESPONSE=$(curl -s -X GET "$BASE_URL/auth/users" \
  -H "Authorization: Bearer invalid.token.here" \
  -H "Content-Type: application/json")

echo "Invalid Token Response:"
echo "$INVALID_TOKEN_RESPONSE" | jq '.' 2>/dev/null || echo "$INVALID_TOKEN_RESPONSE"
echo ""

echo "✅ All tests completed!"
echo ""
echo "📋 Summary:"
echo "- Registration: Check Step 2 response"
echo "- Login & Token: Check Step 3 response"
echo "- Get All Users: Check Step 5 response"
echo "- Token is saved in variable: \$TOKEN"
echo ""
echo "💡 To use the token manually:"
echo "export AUTH_TOKEN=\"$TOKEN\""
echo "curl -X GET $BASE_URL/auth/users -H \"Authorization: Bearer \$AUTH_TOKEN\""
