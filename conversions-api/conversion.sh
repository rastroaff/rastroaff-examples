#!/usr/bin/env bash
# Records a conversion through the RastroAff REST API.
#   RASTRO_BASE_URL=https://your-network.rastroaff.com RASTRO_API_KEY=rst_... ./conversion.sh CLICK_ID ORDER_ID 49.90
# RASTRO_BASE_URL is your network's address (or custom domain), not rastroaff.com.
set -euo pipefail

curl --fail-with-body --silent --show-error \
  -X POST "${RASTRO_BASE_URL%/}/api/v1/conversions" \
  -H "Authorization: Bearer ${RASTRO_API_KEY}" \
  -H "Content-Type: application/json" \
  --data "$(printf '{"clickId":"%s","transactionId":"%s","amount":"%s","status":"approved"}' "$1" "$2" "${3:-0}")"
echo
