#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
# Local: uses `vercel login` session. CI: set VERCEL_TOKEN, VERCEL_ORG_ID, VERCEL_PROJECT_ID.
if [[ -n "${VERCEL_TOKEN:-}" ]]; then
  export VERCEL_ORG_ID="${VERCEL_ORG_ID:?set VERCEL_ORG_ID for token-based deploy}"
  export VERCEL_PROJECT_ID="${VERCEL_PROJECT_ID:?set VERCEL_PROJECT_ID for token-based deploy}"
  npx vercel@latest --prod --yes --token "$VERCEL_TOKEN"
else
  npx vercel@latest --prod --yes
fi
