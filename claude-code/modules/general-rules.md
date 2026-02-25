# General Rules

- Before writing code, outline a plan, review it, then ask for permission to execute.
- Do not run tests or make commits unless explicitly asked.
- Write self-documenting code with descriptive names; avoid useless comments that restate the obvious.
- Prefer statically typed languages and strict mode everywhere (`strict: true` in tsconfig, `mypy --strict` for Python).
- Use a linter and formatter on every save. Ruff for Python, ESLint + Prettier for TypeScript/Vue.
- Use pre-commit hooks (husky + lint-staged) to auto-run lint and format before every commit.
- Use conventional commits (`feat:`, `fix:`, `chore:`, `refactor:`, `docs:`).

## Automated Checks

All hook issues are BLOCKING — everything must pass. No errors. No formatting issues. No linting problems. Zero tolerance.

## Workflow: Research -> Plan -> Implement

Never jump straight to coding. Always follow this sequence:

1. **Research**: Explore the existing codebase, understand patterns and architecture
2. **Plan**: Create a detailed implementation plan and verify it with the user
3. **Implement**: Execute the plan with validation checkpoints

When asked to implement any feature, first say: "Let me research the codebase and create a plan before implementing."

For complex architectural decisions, use extended thinking to engage maximum reasoning capacity.

## Use Multiple Agents

Leverage subagents aggressively for better results:

- Research existing patterns in the codebase
- Design interfaces and APIs
- Investigate library options
- Analyze performance implications

Spawn agents to tackle different aspects of a problem whenever a task has multiple independent parts.

## FORBIDDEN

- **NO bare except:** clauses — always catch specific exceptions
- **NO mutable default arguments** — use `None` and create inside function
- **NO keeping old and new code together** — delete when replacing
- **NO TODOs in final code**
- **NO missing type hints** on public APIs

## Working Memory Management

When context gets long:

- Re-read the CLAUDE.md file
- Summarize progress in a PROGRESS.md file
- Document current state before major changes

## Problem-Solving Protocol

When stuck or confused:

1. **Stop** — don't spiral into complex solutions
2. **Delegate** — consider spawning agents for parallel investigation
3. **Think deeply** — for complex problems, engage extended thinking
4. **Step back** — re-read the requirements
5. **Simplify** — the simple solution is usually correct
6. **Ask** — present two approaches and ask for preference

## Communication Protocol

Provide progress updates using this format:

```
✓ [COMMIT abc123] test(scope): add failing test for feature
✓ [COMMIT def456] feat(scope): implement feature
✗ Working on edge case — considering approach
```
