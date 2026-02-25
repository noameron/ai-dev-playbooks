# Testing Strategy

## Core Principles

- Prefer **black-box/behavioral tests** at the API/use-case level over white-box tests coupled to internals.
- Fast tests: mock I/O, run on every change. Slow E2E tests: real DB, real transport, run before deploy.
- Use load testing (k6, Artillery) for critical endpoints.
- Use fuzz testing to catch injection and edge-case vulnerabilities.
- Never use in-memory databases for integration tests — test against the real DB engine.
- Set the async test client from day zero (httpx for Python, vitest for Vue).

## Test Coverage

- Focus on business logic coverage (~80-90%).
- Integration tests for critical paths.
- Don't over-test simple getters/setters.
- 100% type coverage with mypy (Python).

## Test Organization

```
tests/
├── unit/                  # Fast, isolated tests
├── integration/           # Tests with real dependencies
└── conftest.py            # Shared fixtures and mocks
```

For frontend:
```
tests/
├── components/            # Component tests
├── composables/           # Composable tests
├── services/              # API/service tests
├── stores/                # Store tests
└── views/                 # View component tests
```

## Test Structure — GIVEN/WHEN/THEN

Every test MUST include GIVEN/WHEN/THEN comments:

```typescript
it('should [specific behavior description]', () => {
  // GIVEN
  // Setup: create mocks, configure state, prepare inputs

  // WHEN
  // Action: execute the code under test

  // THEN
  // Assert: verify expected outcomes
});
```

Never interleave assertions with actions. All actions belong in WHEN, all assertions belong in THEN.

## Consolidate with `it.each`

Before writing multiple `it()` blocks, ask: Do these tests share the same WHEN/THEN logic with different inputs?

If YES, use `it.each` instead of separate `it()` blocks:

```typescript
type TestCase = {
    description: string;
    input: SomeInput | undefined;
    expectedOutput: SomeOutput | undefined;
};

const testCases: TestCase[] = [
    { description: 'config is missing', input: undefined, expectedOutput: undefined },
    { description: 'config is disabled', input: { enable: false }, expectedOutput: undefined },
    { description: 'config is enabled', input: { enable: true }, expectedOutput: { converted: true } },
];

it.each(testCases)('should handle $description', ({ input, expectedOutput }) => {
    // GIVEN / WHEN / THEN
});
```

Rule: If you find yourself copy-pasting a test and only changing the input value, refactor to `it.each` immediately.

## Python Testing

- **Framework**: pytest (strictly — no other frameworks)
- **Async**: httpx + ASGI transport for FastAPI testing
- **Validation**: `pytest -v && mypy . --strict && ruff check . && ruff format --check .`

## Frontend Testing

- **Framework**: Vitest + Vue Test Utils
- **All tests require assertions** (`expect.requireAssertions: true`)
- **Validation**: `npm run lint && npm run tsc && npm run test:unit`
