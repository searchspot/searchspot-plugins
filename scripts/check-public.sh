#!/usr/bin/env bash
# This repository is public. Fails when a tracked file is outside the allowlist below, or when a
# tracked file contains a credential or an internal-only reference. TruffleHog (CI) covers
# secrets more broadly; this catches what a secret scanner does not know is private.
set -euo pipefail

cd "$(dirname "$0")/.."

allowed='^(README\.md|LICENSE|CLAUDE\.md|server\.json|\.gitignore|\.claude-plugin/marketplace\.json|scripts/[a-z-]+\.sh|\.github/(workflows/[a-z-]+\.yml|dependabot\.yml)|claude/(README\.md|LICENSE|\.mcp\.json|\.claude-plugin/plugin\.json|assets/[a-z-]+\.(svg|png)|skills/[a-z-]+/SKILL\.md)|chatgpt/(plugin\.json|mcp\.json|assets/[a-z-]+\.png))$'

status=0

unexpected=$(git ls-files | grep -Ev "$allowed" || true)
if [[ -n "$unexpected" ]]; then
  echo "Files outside the public allowlist (scripts/check-public.sh):" >&2
  echo "$unexpected" | sed 's/^/  /' >&2
  status=1
fi

# Credentials and internal-only references. Each pattern is something that must never be public.
denied=(
  'ssk_(live|test)_[A-Za-z0-9_-]{10,}'      # SearchSpot developer API keys
  'sk-[A-Za-z0-9]{20,}'                     # provider API keys
  'BEGIN [A-Z ]*PRIVATE KEY'
  'client_secret'
  '\.svc\.cluster\.local|\.svc\b'           # cluster-internal hosts
  'beta(-api|-ui)?\.searchspot\.ai'         # non-production environments
  'localhost:[0-9]+'
  '\.java\b|api-monolith|application\.properties'  # private source paths
)
for pattern in "${denied[@]}"; do
  hits=$(git grep -nIE "$pattern" -- . ':!scripts/check-public.sh' || true)
  if [[ -n "$hits" ]]; then
    echo "Not for a public repo (/$pattern/):" >&2
    echo "$hits" | sed 's/^/  /' >&2
    status=1
  fi
done

if [[ $status -eq 0 ]]; then
  echo "Public check passed: $(git ls-files | wc -l | tr -d ' ') files"
fi
exit $status
