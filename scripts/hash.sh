#!/usr/bin/env bash
set -euo pipefail

mkdir -p evidence reports
TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
COMMIT_SHA=$(git rev-parse --short HEAD 2>/dev/null || echo "local-run")

echo "=== OWASP Security Evidence Manifest ===" > evidence/manifest.txt
echo "Timestamp (UTC): $TIMESTAMP" >> evidence/manifest.txt
echo "Commit: $COMMIT_SHA" >> evidence/manifest.txt
echo "----------------------------------------" >> evidence/manifest.txt

if ls reports/* >/dev/null 2>&1; then
  sha256sum reports/* > evidence/sha256sums.txt
  cat evidence/sha256sums.txt >> evidence/manifest.txt
else
  echo "No report files found in reports/" >> evidence/manifest.txt
fi

cat evidence/manifest.txt
