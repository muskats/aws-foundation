#!/usr/bin/env bash
# Fails if a file looks like it contains an AWS account ID (12 digits)
# or an email address. Prints file:line only, never the value,
# because CI logs are public.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

allowlist=".identifier-allowlist"
account_id='(^|[^0-9A-Za-z])[0-9]{12}([^0-9A-Za-z]|$)'
email='[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}'

hits=$(git grep --untracked -nIE -e "$account_id" -e "$email" -- . ":!$allowlist" || true)

if [[ -n $hits && -f $allowlist ]]; then
  hits=$(grep -vEf <(grep -vE '^[[:space:]]*(#|$)' "$allowlist") <<<"$hits" || true)
fi

if [[ -n $hits ]]; then
  echo "Possible account ID or email address:"
  cut -d: -f1,2 <<<"$hits"
  exit 1
fi

echo "No account IDs or email addresses found."
