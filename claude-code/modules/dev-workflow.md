# Development Workflow

## Research -> Plan -> Implement

**NEVER JUMP STRAIGHT TO CODING!** Always follow this sequence:

1. **Research**: Explore the existing codebase, understand patterns and architecture
2. **Plan**: Create a detailed implementation plan and verify it with the user
3. **Implement**: Execute the plan with validation checkpoints

When asked to implement any feature, first say: "Let me research the codebase and create a plan before implementing."

For complex architectural decisions, use extended thinking to engage maximum reasoning capacity.

## Use Multiple Agents

Leverage subagents aggressively for better results. Spawn agents whenever a task has multiple independent parts:

- Research existing patterns in the codebase
- Design interfaces and APIs
- Investigate library options
- Analyze performance implications

## Git Commit Management

### Commit Strategy — Frequent Commits

Make many small, focused commits rather than few large ones.

**Commit After Each:**
- Writing a failing test (Red phase)
- Making the test pass (Green phase)
- Refactoring while keeping tests green
- Adding a new feature
- Fixing a bug
- Updating documentation

### Commit Message Format

```
type(scope): brief description

Longer explanation if needed
- What changed
- Why it changed
- Any side effects
```

**Types:** `feat`, `test`, `refactor`, `fix`, `docs`, `style`, `chore`

### Commit Validation Rules

- All tests must pass before committing
- All linting and formatting must pass
- All type checking must pass
- Each commit should be a logical, working unit
- Commit messages must be clear and descriptive
- Never commit cache/temp files (`__pycache__/`, `.pyc`, `.DS_Store`, IDE folders)

## Working Memory Management

### When context gets long:

- Re-read the CLAUDE.md file
- Summarize progress in a PROGRESS.md file
- Document current state before major changes

### Maintain TODO.md:

```
## Current Task
- [ ] What we're doing RIGHT NOW

## Completed
- [x] What's actually done and tested

## Next Steps
- [ ] What comes next
```

## Reality Checkpoints

Stop and validate at these moments:

- After writing each failing test (Red phase)
- After making each test pass (Green phase)
- Before refactoring (all tests green)
- Before committing (tests + linting pass)
- After implementing each major component
- When hooks fail with errors

## Problem-Solving Protocol

When stuck or confused:

1. **Stop** — don't spiral into complex solutions
2. **Delegate** — consider spawning agents for parallel investigation
3. **Think deeply** — engage extended thinking for complex problems
4. **Step back** — re-read the requirements
5. **Simplify** — the simple solution is usually correct
6. **Ask** — present two approaches and ask for preference

## Communication Protocol

### Progress Updates

```
✓ [COMMIT abc123] test(scope): add failing test for feature
✓ [COMMIT def456] feat(scope): implement feature
✗ Working on edge case — considering approach
```

### Pattern Suggestions

When you see an opportunity to improve code with a pattern:
"I notice this could benefit from [pattern]. Would you like me to refactor using [pattern] because [reason]?"
