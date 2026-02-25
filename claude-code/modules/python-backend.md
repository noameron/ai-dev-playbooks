# Python Backend

## Project Structure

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

## Python DOs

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
- Use `pathlib.Path` for all file path operations.
- Use dataclasses/Pydantic for structured data.
- Use early returns to reduce nesting.

## Python DON'Ts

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
- **DON'T** use string concatenation for paths — use `pathlib.Path`.
- **DON'T** use string concatenation for SQL queries or system commands.

## Documentation

- Docstrings for complex functions only (Google or Sphinx style).
- Document: complex logic, non-obvious behavior, public APIs, exceptions.
- Skip: self-explanatory functions, getters/setters, standard constructors.
- If the code is clear, don't document it.

## Design Patterns

Suggest when appropriate, never auto-implement:

- **Factory Pattern**: Only when centralizing object creation or creating related objects together
- **Dependency Injection**: Generally avoid
- **Other patterns**: Suggest when they genuinely improve the solution

## Environment Setup

- Python Version: 3.12+
- Virtual Environment: Always work within venv
- Dependencies: Use best-in-class libraries
- Use `ruff` for linting + formatting, `mypy` for type checking, `pytest` for testing

## Validation Command

```bash
pytest -v && ruff check . && ruff format --check . && mypy . --strict
```
