---
name: release-note
description: Generate Slack messages for Claude Code releases. Scans .claude directory changes and creates formatted announcements.
user-invocable: true
---

# Slack Release Message Generator

Generate Slack announcement messages for Claude Code changes.

## Template

```
Author: @<user-name>
Short Description:
Designed for: Cursor/ClaudeCode/etc.
Repositories: <repo-name>
Release Type: Agent/Slash Command/Skill/Rule
How to Trigger:
Example Prompt:
```

## Workflow

1. Run: `git diff origin/master...HEAD --name-only -- .claude/`
2. For each changed file under `.claude/`:
   - Read the file to understand what it does
   - Determine Release Type from path:
     - `skills/*/SKILL.md` -> Skill or Slash Command
     - `agents/*.md` -> Agent
     - `scripts/*.sh` -> Hook
     - `commands/*.md` -> Command
     - `settings.json` -> Config
   - Fill in the template fields
3. Combine changes to the same feature into ONE message
4. Return all messages formatted for copy/paste to Slack

## Field Guidelines

| Field | How to determine |
|-------|-----------------|
| Author | Default: @<user-name> |
| Short Description | Extract from file's `description:` field or summarize purpose |
| Designed for | `Claude Code` (or `Cursor/ClaudeCode` if generic) |
| Repositories | Get from `git remote -v` |
| Release Type | Skill / Hook / Slash Command / Rule / Agent |
| How to Trigger | For skills: `/<skill-name>`, for hooks: automatic on event, for agents: spawned by Claude |
| Example Prompt | Realistic usage example |

## Output

Return each message in a code block ready for Slack:

```
Author: @<user-name>
Short Description: Commits with standardized message format and pushes to remote
Designed for: Claude Code
Repositories: <repo-name>
Release Type: Skill
How to Trigger: /commit-and-push
Example Prompt: "commit and push my changes"
```
