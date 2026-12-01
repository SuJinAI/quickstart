#!/usr/bin/env bash
# OpenAI-compatible cURL example for SuJin AI (素槿).
# Taken from https://sujinai.com/en/ and https://sujinai.com/en/guides/.
# Replace YOUR_SUJINAI_API_KEY with your key from the SuJin AI console.
#
# For the Anthropic protocol, use base URL https://sujinai.com (no /v1 suffix)
# with the official Anthropic SDK. See:
#   ../python/anthropic_example.py
#   ../node/anthropic_example.mjs

set -euo pipefail

curl https://sujinai.com/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_SUJINAI_API_KEY" \
  -d '{
    "model": "gpt-6.2-sol",
    "messages": [
      {"role": "user", "content": "Hello"}
    ]
  }'
