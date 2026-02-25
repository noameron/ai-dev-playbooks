# CI/CD & Deployment

## Deployment

- Automate deployments: tests, lint, type-check, migrations, then deploy.
- Run E2E, load, security, and static analysis checks in CI — block deploy on failure.
- Support rollbacks (blue-green deployment or equivalent).
- Generate code for repetitive CRUD scaffolding only after architecture stabilizes.

## Configuration & Environment

- Store all configurable values in config files or env vars — no inline literals.
- Create hierarchical configs grouped by concern (database, API, auth, tasks).
- Validate required env vars at startup; crash immediately if missing.
- Use `docker-compose` or equivalent for one-command local setup including DB, cache, and dependencies.
- Keep `.env.example` in version control with dummy values; never commit real `.env` files.
