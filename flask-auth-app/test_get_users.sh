#!/bin/bash

# Test script for the new "Get All Users" route
echo "🧪 Testing Get All Users Route"
echo "================================"

BASE_URL="http://127.0.0.1:7000"

# Step 1: Register a few test users
echo "📝 Step 1: Registering test users..."

curl -s -X POST "$BASE_URL/auth/register" \
  -H "Content-Type: application/json" \
  -d '{"email": "user1@example.com", "password": "TestPass123"}' | jq '.'

echo ""

curl -s -X POST "$BASE_URL/auth/register" \
  -H "Content-Type: application/json" \
  -d '{"email": "user2@example.com", "password": "TestPass456"}' | jq '.'

echo ""

curl -s -X POST "$BASE_URL/auth/register" \
  -H "Content-Type: application/json" \
  -d '{"email": "admin@example.com", "password": "AdminPass789"}' | jq '.'

echo ""

# Step 2: Login to get a token
echo "🔐 Step 2: Logging in to get access token..."

TOKEN_RESPONSE=$(curl -s -X POST "$BASE_URL/auth/login" \
  -H "Content-Type: application/json" \
  -d '{"email": "admin@example.com", "password": "AdminPass789"}')

echo "$TOKEN_RESPONSE" | jq '.'

# Extract token
TOKEN=$(echo "$TOKEN_RESPONSE" | jq -r '.access_token')

if [ "$TOKEN" = "null" ] || [ -z "$TOKEN" ]; then
    echo "❌ Failed to get access token!"
    exit 1
fi

echo "✅ Token obtained: ${TOKEN:0:20}..."
echo ""

# Step 3: Test the new Get All Users route
echo "👥 Step 3: Getting all users..."

curl -s -X GET "$BASE_URL/auth/users" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" | jq '.'

echo ""

# Step 4: Test pagination
echo "📄 Step 4: Testing pagination (page 1, 2 users per page)..."

curl -s -X GET "$BASE_URL/auth/users?page=1&per_page=2" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" | jq '.'

echo ""

# Step 5: Test without token (should fail)
echo "🚫 Step 5: Testing without token (should fail)..."

curl -s -X GET "$BASE_URL/auth/users" \
  -H "Content-Type: application/json" | jq '.'

echo ""

# Step 6: List all available endpoints
echo "🔗 Step 6: Available endpoints..."

curl -s -X GET "$BASE_URL/auth/test" \
  -H "Content-Type: application/json" | jq '.'

echo ""
echo "✅ Test completed!"
