# CLAUDE.md — Full-Stack Project Instructions

## General Rules

- Before writing code, outline a plan, review it, then ask for permission to execute.
- Do not run tests or make commits unless explicitly asked.
- Write self-documenting code with descriptive names; avoid useless comments that restate the obvious.
- Prefer statically typed languages and strict mode everywhere (`strict: true` in tsconfig, `mypy --strict` for Python).
- Use a linter and formatter on every save. Ruff for Python, ESLint + Prettier for TypeScript/Vue.
- Use pre-commit hooks (husky + lint-staged) to auto-run lint and format before every commit.
- Use conventional commits (`feat:`, `fix:`, `chore:`, `refactor:`, `docs:`).

---

## Python Backend

### Project Structure

Organize by **domain/feature**, not by file type. Each domain gets its own folder with router, schemas, models, service, dependencies, exceptions, constants, config, and utils.

```
src/
├── auth/
│   ├── router.py
│   ├── schemas.py      # Pydantic models
│   ├── models.py       # DB models
│   ├── service.py      # Business logic
│   ├── dependencies.py
│   ├── exceptions.py
│   ├── constants.py
│   └── config.py
├── posts/
│   └── ...
├── config.py           # Global config
├── database.py
└── main.py
```

### Python DOs

- Use Pydantic for **all** data validation — request bodies, responses, config, env vars. Leverage built-in validators (Field, EmailStr, AnyUrl, regex patterns).
- Create a **custom base Pydantic model** with standard datetime serialization and a `serializable_dict()` method.
- Split `BaseSettings` per domain (e.g., `AuthConfig`, `DatabaseConfig`) instead of one giant settings file.
- Use **FastAPI dependencies** for DB-level validation (e.g., "does this resource exist?") instead of repeating checks in every route.
- Chain and reuse dependencies; FastAPI caches them per request.
- Prefer `async` dependencies over `sync` — sync runs in a threadpool, which has overhead.
- Set explicit **SQLAlchemy naming conventions** for indexes, foreign keys, constraints, and primary keys.
- Use Alembic for migrations. Make them static, revertable, with human-readable slugs (e.g., `2024-03-15_add_user_email_idx.py`).
- Follow **SQL-first, Pydantic-second**: do joins, aggregation, and JSON building in SQL, then validate with Pydantic.
- Set the async test client (httpx + ASGI transport) from day zero.
- Use `ruff` for linting and formatting (replaces black, isort, autoflake).
- Use type hints (`mypy`) for all non-test code.
- Use absolute imports; no relative imports.
- Format imports: standard library -> third-party -> local.
- Use `logging` module, never bare `print()` for debugging.
- Use `None` as default for mutable arguments (`def f(items=None)`), never `def f(items=[])`.
- Use `isinstance()` instead of `type()` for type checks.
- Always catch **specific** exceptions, never bare `except:`.
- Use f-strings for string formatting.
- Use `all()`, `any()`, `enumerate()`, `zip()` instead of manual loops.
- Use context managers (`with`) for resource handling.
- Use generators for large datasets to save memory.
- Use `dict.get(key, default)` instead of manual key-checking.
- Avoid wildcard imports (`from module import *`).

### Python DON'Ts

- **DON'T** make routes `async` if they only do blocking I/O — use plain `def` (FastAPI runs it in a threadpool safely). An `async def` with `time.sleep()` blocks the entire event loop.
- **DON'T** use `asyncio` for CPU-intensive tasks — send those to a separate process (GIL limitation).
- **DON'T** return Pydantic objects expecting optimization — FastAPI creates the model twice (once by you, once for response_model validation).
- **DON'T** show API docs in production. Only enable Swagger on `local` and `staging` environments.
- **DON'T** store secrets in source code, config files, or pass them in URLs/query strings.
- **DON'T** log sensitive data (passwords, tokens, emails, credit card numbers).
- **DON'T** use `console.log`/`print` in production — use structured loggers.
- **DON'T** use in-memory/embedded databases (SQLite) for integration tests — test with the real DB engine.
- **DON'T** use mutable default arguments.
- **DON'T** use bare `except:` blocks.
- **DON'T** reinvent the wheel — check for built-in functions first.
- **DON'T** use `len(x) == 0` to check emptiness — use `if not x:`.
- **DON'T** use old-style `%` string formatting or `+` concatenation.

---

## Backend Endpoints & CRUD

### API Design DOs

- Use consistent HTTP methods: `GET` read, `POST` create, `PUT/PATCH` update, `DELETE` remove.
- Return appropriate status codes: `201 Created`, `200 OK`, `204 No Content`, `4xx` client errors, `5xx` server errors.
- Always version endpoints (`/api/v1/resource`).
- Document every endpoint with OpenAPI/Swagger — include descriptions, examples, request/response models, and error responses.
- Always support **pagination** on list endpoints; never return all rows.
- For list endpoints, return only the fields needed for listing; reserve full payloads for single-resource reads.
- Implement **rate limiting**, especially on auth endpoints.
- Use RESTful path naming with consistent variable names to enable dependency reuse.

### API Design DON'Ts

- **DON'T** create N+1 query patterns in list endpoints — use explicit joins or batch loading.
- **DON'T** skip input validation. Validate: existence -> size -> lexical -> syntax -> semantics (cheapest checks first).
- **DON'T** accept input without size limits (potential DoS vector).
- **DON'T** pass sensitive data in query parameters.
- **DON'T** mix concerns — keep routes thin, business logic in service layer, DB access in models/repository.

---

## Database Interactions

### DOs

- Use an ORM (SQLAlchemy, Prisma, Drizzle) over raw SQL to prevent SQL injection.
- Manage schema changes via **versioned migrations** (Alembic for Python, Prisma Migrate or Drizzle for TS). Treat migrations as code.
- Use **seeding scripts** for dev/test data.
- Set a DB naming convention: `lower_case_snake`, singular form, group with module prefix (e.g., `payment_account`), `_at` suffix for datetime, `_date` suffix for date.
- Create automated, encrypted backups stored on separate/remote storage.
- Centralize DB config (host, port, pool size) in env vars or config files — never inline.
- Add connection pooling and monitor pool usage.
- Implement graceful shutdown: stop new requests -> finish in-flight -> close DB connections -> exit.

### DON'Ts

- **DON'T** drop columns/tables without tested backups and an explicit data migration.
- **DON'T** store credentials in source code or config files — use env vars or a secrets manager.
- **DON'T** skip backups before running schema migrations.
- **DON'T** inline connection strings or credentials in code.

---

## Frontend — Vue.js 3 + TypeScript

### Project Structure

```
src/
├── api/modules/          # API calls split by domain
├── assets/               # Images, styles
├── components/
│   ├── base/             # Base UI components (Button, Input)
│   └── business/         # Business-specific shared components
├── composables/          # Composition functions (useAuth, useRequest)
├── layouts/              # Page layouts
├── router/modules/       # Route modules by domain
├── stores/modules/       # Pinia stores by domain
├── types/                # Global type definitions
├── utils/                # Pure utility functions (formatDate, debounce)
├── views/                # Page components by domain
├── App.vue
└── main.ts
```

Separate `composables/` (reactive logic) from `utils/` (pure functions).

### TypeScript DOs

- Enable `strict: true` in tsconfig.json — always.
- Use TypeScript for **all** code.
- Use `interface` when you expect extension/implementation (extends, implements) for cross-module boundaries. Use `type` for plain data modeling (props/DTOs) and any union/intersection or mapped/utility types.
- Use `defineProps<Props>()` and `defineEmits<Emits>()` with generics for type-safe component contracts.
- Use `withDefaults()` for prop defaults.
- Use descriptive variable names with auxiliary verbs (`isLoading`, `hasError`, `canSubmit`).
- Use the `function` keyword for pure functions (benefits from hoisting).
- Favor named exports.
- Use `vue-tsc` for type checking.

### TypeScript DON'Ts

- **DON'T** use `any` — ban `@typescript-eslint/no-explicit-any` via ESLint.
- **DON'T** use enums — use `as const` objects or maps for better type safety and tree-shaking.
- **DON'T** use classes for components or logic — use functional/declarative patterns.

### Vue.js 3 DOs

- Always use **Composition API** with `<script setup lang="ts">`.
- Use **Pinia** for state management with Composition API style (`defineStore` + `ref`/`computed`).
- Use `storeToRefs()` when destructuring reactive state from Pinia stores.
- Use **composables** (`useXxx`) to extract and reuse reactive logic.
- Implement route-level **lazy loading** with `() => import('@/views/...')`.
- Use `Suspense` with a fallback UI for async components.
- Use VueUse functions for common reactive utilities.
- Implement responsive design with Tailwind CSS, mobile-first approach.
- Optimize images: WebP format, lazy loading, explicit dimensions.
- Use `unplugin-auto-import` to auto-import Vue/Router/Pinia APIs.
- Split route guards into separate functions by concern (auth, permissions, analytics).
- Use lowercase-with-dashes for directories (e.g., `components/auth-wizard`).

### Vue.js 3 DON'Ts

- **DON'T** use Options API for new code — Composition API is the standard.
- **DON'T** use Vuex — use Pinia (smaller, better TS support, no mutations boilerplate).
- **DON'T** destructure Pinia store state directly (loses reactivity) — use `storeToRefs()`.
- **DON'T** use Class-based components.
- **DON'T** stuff all logic into `beforeEach` — split into dedicated guard functions.
- **DON'T** use Reactivity Transform (deprecated).
- **DON'T** pile all types into a single `types/` file — keep component-internal types in the component file.

---

## Security Checklist

- Validate **all** inputs at the boundary: presence, size, character set, format, semantics.
- Enforce least privilege: minimum DB permissions per service, minimum open ports, minimum user access.
- Use TLS for all external traffic.
- Use strong encryption (RSA >= 2048-bit, SHA-2 >= 256-bit, AES >= 128-bit). Never use MD5 or SHA-1.
- Store secrets in env vars or secrets manager; add `.env` to `.gitignore`; maintain a `.env.example` with dummy values.
- Fail fast at startup if required env vars are missing.
- Monitor third-party dependency vulnerabilities regularly.
- Run `bandit` (Python) and `eslint-plugin-security` (JS/TS) in CI.

---

## Testing Strategy

- Prefer **black-box/behavioral tests** at the API/use-case level over white-box tests coupled to internals.
- Fast tests: mock I/O, run on every change. Slow E2E tests: real DB, real transport, run before deploy.
- Use load testing (k6, Artillery) for critical endpoints.
- Use fuzz testing to catch injection and edge-case vulnerabilities.
- Never use in-memory databases for integration tests — test against the real DB engine.
- Set the async test client from day zero (httpx for Python, vitest for Vue).

---

## Logging & Monitoring

- Use structured JSON logging with levels (`debug`, `info`, `warn`, `error`).
- Include timestamps, correlation IDs, and user IDs in every log line.
- Write logs to stdout; let infrastructure handle routing to files/cloud.
- Never log sensitive data — sanitize logs to remove secrets automatically.
- Expose a `/health` endpoint that checks DB connectivity and critical dependencies.
- Use telemetry spans (OpenTelemetry) for tracing execution times across endpoints, event handlers, and DB queries.
- Monitor: connectivity, response time, error rate, CPU/memory, storage.

---

## Configuration & Environment

- Store all configurable values in config files or env vars — no inline literals.
- Create hierarchical configs grouped by concern (database, API, auth, tasks).
- Validate required env vars at startup; crash immediately if missing.
- Use `docker-compose` or equivalent for one-command local setup including DB, cache, and dependencies.
- Keep `.env.example` in version control with dummy values; never commit real `.env` files.

---

## CI/CD & Deployment

- Automate deployments: tests, lint, type-check, migrations, then deploy.
- Run E2E, load, security, and static analysis checks in CI — block deploy on failure.
- Support rollbacks (blue-green deployment or equivalent).
- Generate code for repetitive CRUD scaffolding only after architecture stabilizes.
