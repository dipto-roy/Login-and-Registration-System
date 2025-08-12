#!/bin/bash

# Test script for Public API endpoints (NO TOKEN REQUIRED)
echo "🌍 Testing Public API Endpoints (No Authentication Required)"
echo "=========================================================="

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
echo -e "${BLUE}📋 Step 2: API Information...${NC}"
curl -s -X GET "$BASE_URL/api/" | jq '.'

echo ""
echo -e "${BLUE}❤️ Step 3: Health Check...${NC}"
curl -s -X GET "$BASE_URL/api/health" | jq '.'

echo ""
echo -e "${BLUE}📊 Step 4: Get User Count...${NC}"
curl -s -X GET "$BASE_URL/api/users/count" | jq '.'

echo ""
echo -e "${BLUE}👥 Step 5: Get All Users (No Token Required)...${NC}"
curl -s -X GET "$BASE_URL/api/users" | jq '.'

echo ""
echo -e "${BLUE}📄 Step 6: Get Users with Pagination...${NC}"
echo "Getting first 2 users (page=1, per_page=2):"
curl -s -X GET "$BASE_URL/api/users?page=1&per_page=2" | jq '.'

echo ""
echo -e "${BLUE}👤 Step 7: Get Specific User by ID...${NC}"
echo "Getting user with ID=1:"
curl -s -X GET "$BASE_URL/api/users/1" | jq '.'

echo ""
echo -e "${BLUE}🔍 Step 8: Test Non-existent User...${NC}"
echo "Testing user with ID=999 (should return 404):"
curl -s -X GET "$BASE_URL/api/users/999" | jq '.'

echo ""
echo -e "${GREEN}🎉 Public API Test Completed!${NC}"

echo ""
echo -e "${YELLOW}📋 SUMMARY - Available Public Endpoints:${NC}"
echo -e "${YELLOW}=======================================${NC}"
echo "• GET $BASE_URL/api/ - API information"
echo "• GET $BASE_URL/api/health - Health check"
echo "• GET $BASE_URL/api/users - Get all users"
echo "• GET $BASE_URL/api/users/count - Get user count"
echo "• GET $BASE_URL/api/users/<id> - Get user by ID"
echo ""
echo -e "${YELLOW}🔥 Key Features:${NC}"
echo "• ✅ NO AUTHENTICATION REQUIRED"
echo "• ✅ Pagination support"
echo "• ✅ Error handling"
echo "• ✅ User-friendly responses"
echo ""
echo -e "${YELLOW}📝 Example Usage:${NC}"
echo "curl -X GET '$BASE_URL/api/users'"
echo "curl -X GET '$BASE_URL/api/users?page=1&per_page=5'"
echo "curl -X GET '$BASE_URL/api/users/1'"
