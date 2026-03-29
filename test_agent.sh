#!/bin/bash

# 1. Configuration
SERVICE_URL=$(gcloud run services describe critiq-code --platform managed --region us-central1 --format 'value(status.url)')
TOKEN=$(gcloud auth print-identity-token)
APP_NAME="agent"
USER_ID="dev_user_nz"
SESSION_ID="session_$(date +%s)"

echo "--- Testing Deployed Agent: $APP_NAME ---"

# 2. Test 1: List Apps
echo -e "\n[Test 1] Listing available agents..."
curl -s -X GET "$SERVICE_URL/list-apps" \
  -H "Authorization: Bearer $TOKEN" | jq .

# 3. Test 2: Create/Warmup Session (Fixes 'Session not found')
echo -e "\n[Test 2] Warming up session..."
curl -s -X POST "$SERVICE_URL/apps/$APP_NAME/users/$USER_ID/sessions/$SESSION_ID" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d "{}" | jq .

# 4. Test 3: Send Code for Audit
echo -e "\n[Test 3] Sending code for audit..."
curl -s -X POST "$SERVICE_URL/run" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d "{
    \"app_name\": \"$APP_NAME\",
    \"user_id\": \"$USER_ID\",
    \"session_id\": \"$SESSION_ID\",
    \"new_message\": {
      \"role\": \"user\",
      \"parts\": [{\"text\": \"Audit this: def log(m): print(m)\"}]
    }
  }" | jq .
