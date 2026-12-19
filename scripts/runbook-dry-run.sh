#!/usr/bin/env bash
# Local simulation of runbook php-composer-dependency-fix (steps 6-7 of the demo).
# Usage: scripts/runbook-dry-run.sh [package]   (default guzzlehttp/psr7)
set -euo pipefail
PKG="${1:-guzzlehttp/psr7}"
BRANCH="devrer/fix-${PKG//\//-}"
cd "$(dirname "$0")/.."

echo "== 1. Gate (before) =="; composer audit --locked --no-dev || echo "(gate failing, as expected)"
OLD=$(composer show --locked "$PKG" | awk '/^versions/{print $4}')

echo "== 2. Branch =="
if git rev-parse --git-dir >/dev/null 2>&1; then git checkout -b "$BRANCH"; else echo "(not a git repo; skipping branch)"; fi

echo "== 3. Bounded update: only $PKG (no -W, composer.json untouched) =="
composer update "$PKG" --no-audit
NEW=$(composer show --locked "$PKG" | awk '/^versions/{print $4}')
echo "$PKG: $OLD -> $NEW"
OLD_MAJOR=${OLD#v}; OLD_MAJOR=${OLD_MAJOR%%.*}; NEW_MAJOR=${NEW#v}; NEW_MAJOR=${NEW_MAJOR%%.*}
if [ "$OLD_MAJOR" != "$NEW_MAJOR" ]; then echo "MAJOR bump: refusing, route to owner"; exit 2; fi

echo "== 4. Gate (after) =="; composer audit --locked --no-dev
echo "== 5. Tests =="; composer install --no-audit -q; vendor/bin/phpunit \
  || { echo "Tests failed: stop, close branch, escalate with evidence"; exit 3; }
echo "== Done: open PR (human merges). Rollback = close the PR. =="
