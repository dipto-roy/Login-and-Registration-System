#!/bin/bash

# Complete API Test for Getting All Users with JWT Authentication
echo "🧪 Complete User API Test with JWT Authentication"
echo "==============================================="

BASE_URL="http://127.0.0.1:3000"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🔄 Step 1: Testing server connection...${NC}"
SERVER_RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" "$BASE_URL/")
if [ "$SERVER_RESPONSE" = "200" ]; then
    echo -e "${GREEN}✅ Server is running on $BASE_URL${NC}"
else
    echo -e "${RED}❌ Server is not running. Please start the Flask app first.${NC}"
    echo "Run: cd src && python3 app.py"
    exit 1
fi

echo ""
echo -e "${BLUE}📝 Step 2: Registering a test user...${NC}"

REGISTER_RESPONSE=$(curl -s -X POST "$BASE_URL/auth/register" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "testuser@example.com",
    "password": "TestPass123"
  }')

echo "Registration Response:"
echo "$REGISTER_RESPONSE" | jq '.'

# Check if registration was successful or user already exists
REGISTER_STATUS=$(echo "$REGISTER_RESPONSE" | jq -r '.message // empty')
if [[ "$REGISTER_STATUS" == *"successfully"* ]] || [[ "$REGISTER_STATUS" == *"already exists"* ]]; then
    echo -e "${GREEN}✅ User registration handled successfully${NC}"
else
    echo -e "${YELLOW}⚠️  Registration response: $REGISTER_STATUS${NC}"
fi

echo ""
echo -e "${BLUE}🔐 Step 3: Logging in to get JWT token...${NC}"

TOKEN_RESPONSE=$(curl -s -X POST "$BASE_URL/auth/login" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "testuser@example.com",
    "password": "TestPass123"
  }')

echo "Login Response:"
echo "$TOKEN_RESPONSE" | jq '.'

# Extract JWT token
TOKEN=$(echo "$TOKEN_RESPONSE" | jq -r '.access_token // empty')

if [ -z "$TOKEN" ] || [ "$TOKEN" = "null" ]; then
    echo -e "${RED}❌ Failed to get JWT token${NC}"
    echo "Login response was: $TOKEN_RESPONSE"
    exit 1
fi

echo -e "${GREEN}✅ JWT Token obtained successfully${NC}"
echo -e "${YELLOW}Token (first 30 chars): ${TOKEN:0:30}...${NC}"

echo ""
echo -e "${BLUE}👥 Step 4: Getting all users with JWT token...${NC}"

USERS_RESPONSE=$(curl -s -X GET "$BASE_URL/auth/users" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json")

echo "All Users Response:"
echo "$USERS_RESPONSE" | jq '.'

# Check if we got users successfully
USER_COUNT=$(echo "$USERS_RESPONSE" | jq -r '.users | length // 0')
if [ "$USER_COUNT" -gt 0 ]; then
    echo -e "${GREEN}✅ Successfully retrieved $USER_COUNT users${NC}"
else
    echo -e "${YELLOW}⚠️  No users found or error occurred${NC}"
fi

echo ""
echo -e "${BLUE}🔍 Step 5: Testing pagination...${NC}"

PAGINATED_RESPONSE=$(curl -s -X GET "$BASE_URL/auth/users?page=1&per_page=2" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json")

echo "Paginated Users Response (page=1, per_page=2):"
echo "$PAGINATED_RESPONSE" | jq '.'

echo ""
echo -e "${BLUE}🚫 Step 6: Testing without token (should fail)...${NC}"

NO_TOKEN_RESPONSE=$(curl -s -X GET "$BASE_URL/auth/users" \
  -H "Content-Type: application/json")

echo "Response without token:"
echo "$NO_TOKEN_RESPONSE" | jq '.'

ERROR_MESSAGE=$(echo "$NO_TOKEN_RESPONSE" | jq -r '.message // empty')
if [[ "$ERROR_MESSAGE" == *"Token is missing"* ]]; then
    echo -e "${GREEN}✅ Security working: Access denied without token${NC}"
else
    echo -e "${RED}❌ Security issue: Access granted without token${NC}"
fi

echo ""
echo -e "${BLUE}🔧 Step 7: Testing other endpoints...${NC}"

echo "Testing user profile:"
PROFILE_RESPONSE=$(curl -s -X GET "$BASE_URL/auth/profile" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json")
echo "$PROFILE_RESPONSE" | jq '.'

echo ""
echo "Testing protected route:"
PROTECTED_RESPONSE=$(curl -s -X GET "$BASE_URL/auth/protected" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json")
echo "$PROTECTED_RESPONSE" | jq '.'

echo ""
echo -e "${GREEN}🎉 Complete API test finished!${NC}"

echo ""
echo -e "${YELLOW}📋 SUMMARY:${NC}"
echo -e "${YELLOW}===========${NC}"
echo "• Server: $BASE_URL"
echo "• JWT Token: ${TOKEN:0:20}..."
echo "• Users retrieved: $USER_COUNT"
echo ""
echo -e "${YELLOW}📖 How to use the API:${NC}"
echo "1. Register: POST $BASE_URL/auth/register"
echo "2. Login: POST $BASE_URL/auth/login"
echo "3. Get Users: GET $BASE_URL/auth/users (with Authorization header)"
echo ""
echo -e "${YELLOW}📝 Example curl command:${NC}"
echo "curl -X GET '$BASE_URL/auth/users' \\"
echo "  -H 'Authorization: Bearer $TOKEN' \\"
echo "  -H 'Content-Type: application/json'"
