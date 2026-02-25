# Test-Driven Development (TDD)

## Core Cycle: Red -> Green -> Refactor

Every feature/fix follows this cycle — no exceptions:

1. **RED** — Write a failing test first that describes the expected behavior
2. **GREEN** — Write minimal production code to make the test pass
3. **REFACTOR** — Clean up code while keeping tests green

This is non-negotiable. Tests come first, implementation follows.

## TDD Cycle Checkpoints

1. Write failing test -> Run tests (should show 1 failure)
2. Write minimal code -> Run tests (should pass)
3. Refactor -> Run tests (should still pass)
4. Commit -> Run full validation suite

## Commit Per Phase

Make a commit after each TDD phase:

```
test(scope): add failing test for feature         # Red
feat(scope): implement feature                    # Green
refactor(scope): clean up implementation          # Refactor
```

## Test Coverage Requirements

- Focus on business logic coverage (~80-90%)
- Integration tests for critical paths
- Don't over-test simple getters/setters
- 100% type coverage

## Focus Testing On

- **Core business logic** — mock external dependencies, test edge cases
- **Error handling** — network failures, invalid inputs, empty data
- **Integration** — end-to-end workflows with mocked external services
- **Edge cases** — missing data, unexpected formats, boundary values

## Simplified Coverage

- Focus on business logic coverage (~80-90%)
- Don't test simple I/O, basic threading, or straightforward data containers
- Apply strict TDD to complex parsing/transformation logic
- Less rigorous testing for simple components

## Agent Delegation Pattern

For projects using TDD agents:

1. **RED** — Delegate to test agent. Include: feature description, file paths, expected behavior, edge cases. Agent writes failing tests.
2. **GREEN** — Main orchestrator writes minimal production code to pass tests.
3. **REFACTOR** — Delegate to test agent again with implementation context. Agent refactors tests and verifies coverage.

**Rule**: Test agent owns test files, main orchestrator owns production code. Never write production code without a failing test first.

## Validation Commands

Python:
```bash
pytest -v && mypy . --strict && ruff check . && ruff format --check .
```

Frontend:
```bash
npm run lint && npm run tsc && npm run test:unit
```
