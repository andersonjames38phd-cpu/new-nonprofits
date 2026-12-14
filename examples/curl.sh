#!/usr/bin/env bash
# New Nonprofits List - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~new-nonprofits"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New public charities in Texas (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "states": [
      "TX"
    ],
    "organizationType": "publicCharity",
    "approvedWithinMonths": 2,
    "maxResults": 1000
  }'

# 2. New private foundations (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "organizationType": "privateFoundation",
    "maxResults": 500
  }'

# 3. New animal rescues (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "categories": [
      "D"
    ],
    "keywords": [
      "rescue"
    ],
    "maxResults": 200
  }'
