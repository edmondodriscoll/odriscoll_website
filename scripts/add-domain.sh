#!/usr/bin/env bash
set -euo pipefail
# Attach a domain you already own to this Vercel project (team-level domain list).
# Usage: ./scripts/add-domain.sh yourdomain.com
# Then at your DNS host, add the records Vercel shows (Dashboard → Domains, or `vercel domains inspect`).
DOMAIN="${1:?usage: $0 yourdomain.com}"
cd "$(dirname "$0")/.."
if [[ -n "${VERCEL_TOKEN:-}" ]]; then
  npx vercel@latest domains add "$DOMAIN" odriscoll_website --token "$VERCEL_TOKEN" --yes
else
  npx vercel@latest domains add "$DOMAIN" odriscoll_website --yes
fi
echo "Next: add DNS at your registrar exactly as Vercel specifies, then wait for SSL."
