# DevRER PHP demo app

Tiny PSR-7 request builder, with `guzzlehttp/psr7` deliberately locked at **2.1.0** (known advisories,
e.g. CVE-2022-24775 / GHSA-q7rv-6hp3-vh96) so the security gate fails.

```bash
composer install --no-audit
vendor/bin/phpunit                      # tests pass
composer audit --locked --no-dev        # FAILS (exit 1) -> scene 1
scripts/runbook-dry-run.sh              # simulates scenes 6-7 locally
composer audit --locked --no-dev        # now passes
```

- `composer.json` allows `^2.1.0`, so the fix is a `composer.lock`-only change.
- CI: `.github/workflows/ci.yml` (gate job + build/test job).
- Runbook: `runbooks/php-composer-dependency-fix.md`.
- To reset the demo: `git checkout composer.lock && composer install --no-audit`
  (or re-seed with `composer update guzzlehttp/psr7:2.1.0 --no-security-blocking`).
- Major-bump / test-failure guardrails: pin a package whose fix needs a new major, or break a test, and rerun the script.
