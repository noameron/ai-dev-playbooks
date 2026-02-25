# AI Dev Playbooks

Reusable playbooks, skills, agents, hooks, and settings for AI-assisted development tools.

## Structure

```
ai-dev-playbooks/
├── claude-code/
│   ├── modules/         # Composable CLAUDE.md building blocks
│   ├── templates/       # Ready-to-use complete CLAUDE.md files
│   ├── skills/          # Reusable skill definitions
│   ├── agents/          # Reusable agent definitions
│   ├── hooks/           # Guard scripts & hook config examples
│   └── settings/        # Global settings
├── cursor/              # Future: Cursor-specific playbooks
└── codex/               # Future: Codex-specific playbooks
```

## Quick Start

### Option 1: Use a template (fastest)

Copy a complete CLAUDE.md to your project root:

```bash
cp claude-code/templates/full-stack-python-vue.md /path/to/project/CLAUDE.md
cp claude-code/templates/python-app.md /path/to/project/CLAUDE.md
cp claude-code/templates/home-assignment.md /path/to/project/CLAUDE.md
```

### Option 2: Compose from modules (flexible)

Pick the modules you need and concatenate them:

```bash
cat claude-code/modules/general-rules.md \
    claude-code/modules/python-backend.md \
    claude-code/modules/security.md \
    claude-code/modules/tdd.md \
    > /path/to/project/CLAUDE.md
```

### Option 3: Add skills, agents, and hooks

Copy reusable components into your project's `.claude/` directory:

```bash
# Skills
cp -r claude-code/skills/commit-and-push /path/to/project/.claude/skills/
cp -r claude-code/skills/code-review /path/to/project/.claude/skills/

# Agents
cp claude-code/agents/code-reviewer.md /path/to/project/.claude/agents/
cp claude-code/agents/unit-tests.md /path/to/project/.claude/agents/

# Hooks
cp claude-code/hooks/commit-message-guard.sh /path/to/project/.claude/scripts/
chmod +x /path/to/project/.claude/scripts/commit-message-guard.sh
```

Then add the hooks config to your `.claude/settings.json` (see `hooks/hooks-config-example.json`).

## Modules

Composable building blocks for CLAUDE.md files. Each covers one topic:

| Module | Description |
|--------|-------------|
| `general-rules.md` | Planning workflow, linting, formatting, conventional commits |
| `python-backend.md` | FastAPI, Pydantic, SQLAlchemy, async rules, Python standards |
| `vue-frontend.md` | Vue 3 Composition API, Pinia, TypeScript strict, project structure |
| `api-design.md` | RESTful patterns, HTTP methods, status codes, pagination |
| `database.md` | ORM usage, migrations, naming conventions, backups |
| `security.md` | Input validation, secrets management, encryption, dependencies |
| `testing.md` | Black-box tests, GIVEN/WHEN/THEN, it.each, real DB integration |
| `logging-monitoring.md` | Structured JSON logging, health endpoints, OpenTelemetry |
| `ci-cd.md` | Automated deployments, env config, docker-compose, rollbacks |
| `dev-workflow.md` | Research->Plan->Implement, subagents, working memory |
| `tdd.md` | Red->Green->Refactor, commit per phase, coverage targets |

## Templates

Ready-to-use complete CLAUDE.md files — copy directly to your project:

| Template | Best For |
|----------|----------|
| `full-stack-python-vue.md` | FastAPI + Vue 3 + TypeScript full-stack apps |
| `python-app.md` | Python applications with TDD and security focus |
| `home-assignment.md` | Coding assignments — simple, human-like, production-minded |

## Skills

Reusable skill definitions for Claude Code:

| Skill | Trigger | Description |
|-------|---------|-------------|
| `commit-and-push` | `/commit-and-push` | Stage, commit with template format, push. Max 5 files per commit |
| `code-review` | Invoked by agents | Structured code review with severity levels |
| `full-pr-review` | `/full-pr-review` | Two-phase pipeline: simplifier then reviewer |
| `release-note` | `/release-note` | Generate Slack-formatted release announcements |

## Agents

Reusable agent definitions:

| Agent | Description |
|-------|-------------|
| `code-simplifier.md` | Analyzes dead code, structure violations, extraction opportunities |
| `code-reviewer.md` | Senior code reviewer with structured output and approval criteria |
| `unit-tests.md` | TDD expert — GIVEN/WHEN/THEN, it.each consolidation, Red-Green-Refactor |

## Hooks

Guard scripts for Claude Code's PreToolUse hook system:

| Hook | Purpose |
|------|---------|
| `commit-message-guard.sh` | Enforces max N staged files, validates commit message template |
| `git-identity-guard.sh` | Validates/auto-fixes git user.name and user.email before commits |
| `hooks-config-example.json` | Example settings.json showing how to wire up the hooks |

## Settings

| File | Purpose |
|------|---------|
| `global-settings.json` | Sound notifications on Stop/Permission/Idle, status line, always thinking |
| `local-settings.json` | Project-level permissions (allow/deny/ask) and hook wiring |

## Customization

Most files contain `<placeholder>` markers or commented-out sections for project-specific customization:

- Hook scripts have configurable values at the top (`MAX_FILES`, `REQUIRED_NAME`, etc.)
- Agent files have `<!-- customization -->` sections for project-specific utilities
- The full-pr-review skill has `<project-code-simplifier>` placeholders to replace with your agent names
