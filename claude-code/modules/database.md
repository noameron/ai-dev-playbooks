# Database Interactions

## DOs

- Use an ORM (SQLAlchemy, Prisma, Drizzle) over raw SQL to prevent SQL injection.
- Manage schema changes via **versioned migrations** (Alembic for Python, Prisma Migrate or Drizzle for TS). Treat migrations as code.
- Use **seeding scripts** for dev/test data.
- Set a DB naming convention: `lower_case_snake`, singular form, group with module prefix (e.g., `payment_account`), `_at` suffix for datetime, `_date` suffix for date.
- Create automated, encrypted backups stored on separate/remote storage.
- Centralize DB config (host, port, pool size) in env vars or config files — never inline.
- Add connection pooling and monitor pool usage.
- Implement graceful shutdown: stop new requests -> finish in-flight -> close DB connections -> exit.

## DON'Ts

- **DON'T** drop columns/tables without tested backups and an explicit data migration.
- **DON'T** store credentials in source code or config files — use env vars or a secrets manager.
- **DON'T** skip backups before running schema migrations.
- **DON'T** inline connection strings or credentials in code.
