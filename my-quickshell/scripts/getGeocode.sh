#!/usr/bin/env bash

API_KEY_FILE="/home/admin/.config/secrets/mapboxapikey"

ADDRESS="$*"

if [[ -z "$ADDRESS" ]]; then
    echo '{"status":"UNKNOWN_ERROR"}'
    exit 1
fi

if [[ ! -f "$API_KEY_FILE" ]]; then
    echo '{"status":"UNKNOWN_ERROR"}'
    exit 1
fi

API_KEY="$(<"$API_KEY_FILE")"

RESPONSE="$(curl -s --get \
    "https://api.mapbox.com/search/geocode/v6/forward" \
    --data-urlencode "q=$ADDRESS" \
    --data-urlencode "access_token=$API_KEY")"

if [[ $? -ne 0 || -z "$RESPONSE" ]]; then
    echo '{"status":"UNKNOWN_ERROR"}'
    exit 1
fi

echo "$RESPONSE"