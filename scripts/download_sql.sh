#!/usr/bin/env bash
# download_sql.sh
# Downloads canonical MIT-LCP scoring SQLs for OASIS and SAPS-II
# Source: github.com/MIT-LCP/mimic-code/tree/main/mimic-iv/concepts/score

set -euo pipefail

SQL_DIR="src/sql"
mkdir -p "$SQL_DIR"

BASE_URL="https://raw.githubusercontent.com/MIT-LCP/mimic-code/main/mimic-iv/concepts/score"

echo "Downloading MIT-LCP scoring SQLs..."

curl -fsSL "$BASE_URL/oasis.sql"  -o "$SQL_DIR/oasis.sql"
curl -fsSL "$BASE_URL/sapsii.sql" -o "$SQL_DIR/sapsii.sql"

# GCS needed for OASIS
GCS_URL="https://raw.githubusercontent.com/MIT-LCP/mimic-code/main/mimic-iv/concepts/score/gcs.sql"
curl -fsSL "$GCS_URL" -o "$SQL_DIR/gcs.sql"

echo "✓ Downloaded:"
echo "   $SQL_DIR/oasis.sql"
echo "   $SQL_DIR/sapsii.sql"
echo "   $SQL_DIR/gcs.sql"
