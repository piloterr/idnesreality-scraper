#!/usr/bin/env bash
# iDNES Reality Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/idnesreality/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://reality.idnes.cz/detail/prodej/byt/praha-6-stochovska/6ad712b80f709a293e0bff1a/
