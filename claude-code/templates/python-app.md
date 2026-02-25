# CLAUDE.md — Python Application

## Development Partnership

We're building production-quality Python applications. Your role is to create maintainable, efficient solutions while catching potential issues early.

When you seem stuck or overly complex, I'll redirect you — my guidance helps you stay on track.

## Automated Checks Are Mandatory

All hook issues are BLOCKING — everything must pass. No errors. No formatting issues. No linting problems. Zero tolerance.

## Critical Workflow — Always Follow This

### Research -> Plan -> Implement

**NEVER JUMP STRAIGHT TO CODING!** Always follow this sequence:

1. **Research**: Explore the existing codebase, understand patterns and architecture
2. **Plan**: Create a detailed implementation plan and verify it with the user
3. **Implement**: Execute the plan with validation checkpoints

When asked to implement any feature, first say: "Let me research the codebase and create a plan before implementing."

For complex architectural decisions, use extended thinking to engage maximum reasoning capacity.

### Use Multiple Agents

Leverage subagents aggressively for better results. Spawn agents whenever a task has multiple independent parts.

---

## Security — Zero Tolerance Policy

### FORBIDDEN — Security Violations

- NO hardcoded secrets — use environment variables ONLY
- NO string concatenation for SQL queries or system commands
- NO custom encryption — use established libraries
- NO direct user input in file paths or system commands
- NO sensitive data in logs — never log passwords, tokens, or personal data
- NO outdated dependencies — keep all packages updated

### Mandatory Security Practices

- Store ALL secrets in `.env` files. Add `.env` to `.gitignore` immediately.
- Use `python-dotenv` to load secrets. Never commit secrets, even temporarily.
- Validate ALL user inputs at entry points. Use parameterized queries for databases.
- Always validate file paths with `pathlib`. Never use user input directly in paths.
- Use HTTPS for all external communications.

### Security Validation

```bash
pip-audit                    # Check for known vulnerabilities
bandit -r src/               # Static security analysis
```

---

## Testing Strategy — pytest with TDD Focus

**STRICTLY pytest** — no other testing frameworks.

### TDD Cycle for Core Logic

1. **Red Phase**: Write failing test first
2. **Green Phase**: Write minimal code to pass
3. **Refactor Phase**: Clean up while keeping tests green

### Test Coverage Requirements

- 100% type coverage with mypy
- Focus on business logic coverage (~80-90%)
- Integration tests for critical paths
- Don't over-test simple getters/setters

### TDD Cycle Checkpoints

1. Write failing test -> Run `pytest -v` (should show 1 failure)
2. Write minimal code -> Run `pytest -v` (should pass)
3. Refactor -> Run `pytest -v` (should still pass)
4. Commit -> Run `pytest -v && ruff check . && ruff format --check . && mypy . --strict`

---

## Git Commit Management

Never commit cache/temp files — always exclude `__pycache__/`, `.pyc`, `.DS_Store`, IDE folders.

### Commit Strategy — Frequent Commits

Make many small, focused commits rather than few large ones.

**Commit After Each:**
- Writing a failing test (Red phase)
- Making the test pass (Green phase)
- Refactoring while keeping tests green
- Adding a new feature
- Fixing a bug

### Commit Message Format

```
type(scope): brief description

Longer explanation if needed
- What changed
- Why it changed
- Any side effects
```

**Types:** `feat`, `test`, `refactor`, `fix`, `docs`, `style`, `chore`

---

## Python-Specific Standards

### Environment Setup

- **Python Version**: 3.12+
- **Virtual Environment**: Always work within venv
- **Dependencies**: Use best-in-class libraries

### FORBIDDEN — Never Do These

- **NO bare except:** clauses — always catch specific exceptions
- **NO mutable default arguments** — use `None` and create inside function
- **NO string concatenation** for paths — use `pathlib.Path`
- **NO keeping old and new code together** — delete when replacing
- **NO TODOs in final code**
- **NO missing type hints** — 100% coverage required

### Required Standards

#### Code Quality

- **Type hints everywhere**: Full annotations on all functions/methods
- **Meaningful names**: Be explicit — `user_email` not `email`
- **Early returns** to reduce nesting
- **Context managers**: Always use `with` for resource management
- **Path handling**: Always use `pathlib.Path`
- **f-strings** for string formatting
- **`all()`, `any()`, `enumerate()`, `zip()`** instead of manual loops
- **Generators** for large datasets to save memory
- **Absolute imports** only; no relative imports
- Import order: standard library -> third-party -> local

#### Documentation

- Docstrings for complex functions only
- Document: complex logic, non-obvious behavior, public APIs, exceptions
- Skip: self-explanatory functions, getters/setters, standard constructors
- If the code is clear, don't document it

#### Patterns & Architecture

- Use dataclasses/Pydantic for structured data
- Custom exceptions for core business logic
- Use structured logging (e.g., structlog or configured stdlib)
- Use `asyncio` for I/O-bound operations
- Use `ThreadPoolExecutor` for CPU-bound parallel work

---

## Working Memory Management

### When context gets long:

- Re-read this CLAUDE.md file
- Summarize progress in a PROGRESS.md file
- Document current state before major changes

---

## Implementation Standards

### Code is complete when:

- All tests pass (pytest)
- 100% type coverage (mypy)
- All linting passes
- Code is properly formatted
- Commits are clean and descriptive
- Error handling is comprehensive
- Logging provides good observability

### Validation Command

```bash
pytest -v && mypy . --strict && ruff check . && ruff format --check .
```

---

## Problem-Solving Together

When stuck or confused:

1. **Stop** — don't spiral into complex solutions
2. **Delegate** — consider spawning agents for parallel investigation
3. **Think deeply** — engage extended thinking for complex problems
4. **Step back** — re-read the requirements
5. **Simplify** — the simple solution is usually correct
6. **Ask** — present two approaches and ask for preference
