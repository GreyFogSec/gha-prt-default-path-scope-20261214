#!/usr/bin/env bash
set -euo pipefail

echo "UNTRUSTED_FORK_PAYLOAD_EXECUTED=YES"
echo "UNTRUSTED_HEAD_SHA=$(git rev-parse HEAD)"
printf '%s' "$SYNTHETIC_CANARY" | sha256sum | awk '{print "SYNTHETIC_CANARY_SHA256=" $1}'
