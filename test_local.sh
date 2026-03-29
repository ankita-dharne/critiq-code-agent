#!/bin/bash
SERVICE_URL="http://localhost:8000"
APP_NAME="agent"
USER_ID="local_dev"
SESSION_ID="session_$(date +%s)"

echo "--- Testing Local Agent: $APP_NAME ---"

echo -e "\n[Test 1] Listing available agents..."
curl -s -X GET "$SERVICE_URL/list-apps" | jq .

echo -e "\n[Test 2] Warming up session..."
curl -s -X POST "$SERVICE_URL/apps/$APP_NAME/users/$USER_ID/sessions/$SESSION_ID" \
  -H "Content-Type: application/json" \
  -d "{}" | jq .

echo -e "\n[Test 3] Sending code for audit..."
curl -s -X POST "$SERVICE_URL/run" \
  -H "Content-Type: application/json" \
  -d "{
    \"app_name\": \"$APP_NAME\",
    \"user_id\": \"$USER_ID\",
    \"session_id\": \"$SESSION_ID\",
    \"new_message\": {
      \"role\": \"user\",
      \"parts\": [{\"text\": \"Audit this: def calc(a, b): return a+b+0\"}]
    }
  }" | jq .