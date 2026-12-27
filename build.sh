#!/usr/bin/env bash
set -euo pipefail

escape_js() {
  local s="$1"
  s="${s//\\/\\\\}"
  s="${s//\"/\\\"}"
  printf '%s' "$s"
}

SUPABASE_URL_VAL="$(escape_js "${SUPABASE_URL:-}")"
SUPABASE_KEY_VAL="$(escape_js "${SUPABASE_PUBLISHABLE_KEY:-}")"
TABLE_NAME_VAL="$(escape_js "${SUPABASE_TABLE_NAME:-learning_entries}")"

cat <<EOF > config.js
window.LEARNLOG_CONFIG = {
  SUPABASE_URL: "${SUPABASE_URL_VAL}",
  SUPABASE_PUBLISHABLE_KEY: "${SUPABASE_KEY_VAL}",
  TABLE_NAME: "${TABLE_NAME_VAL}"
};
EOF

echo "Generated config.js (table: ${TABLE_NAME_VAL})"
