# Runbook: php-composer-dependency-fix

**Class:** SECURITY_VULNERABILITY (PHP / Composer)
**Allowlist:** repo `demo/devrer-php-app`; package `guzzlehttp/psr7`

## Steps
1. Create branch `devrer/fix-<package>` from `main`.
2. `composer update <package> --no-audit` (no `-W`, `composer.json` unchanged).
3. Confirm bump is patch or minor. **Major -> stop, route to owner with recommendation.**
4. `composer audit --locked --no-dev` must pass (gate is never suppressed or lowered).
5. `composer install && vendor/bin/phpunit` must pass. **Failure -> stop, close branch, escalate with evidence.**
6. Open PR linking the incident and advisory. Never push to `main`, never merge.

## Expected diff
`composer.lock` only: `guzzlehttp/psr7` 2.1.0 -> 2.13.x, plus new transitive locks
(`symfony/deprecation-contracts`, `symfony/polyfill-php80`).

## Advisories on 2.1.0 (from `composer audit`)
Reference: CVE-2022-24775 / GHSA-q7rv-6hp3-vh96 (improper header parsing, fixed 2.1.1 = patch),
plus later ones (e.g. CVE-2023-29197, fixed 2.4.5). Latest fix line is 2.13.x (minor bump within `^2`).

## Rollback
Close the PR.
