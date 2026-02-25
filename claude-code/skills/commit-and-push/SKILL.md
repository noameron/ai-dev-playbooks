---
name: commit-and-push
description: Stage all tracked changes, commit with descriptive message, and push to remote. Use when user wants to commit their work, push changes, or save progress.
user-invocable: true
---

# Commit and Push Workflow

Stage all tracked file changes, create a commit, and push to the remote branch.

## Workflow

1. **Check status**: Run `git status` to see all modified and staged files
2. **Review changes**: Run `git diff` to see unstaged changes that will be included
3. **Stage tracked files**: Run `git add -u` to stage all modified tracked files
   - This stages modifications and deletions but NOT new untracked files
   - If there are untracked files the user wants to include, ask before adding them
4. **Review staged changes**: Run `git diff --cached` to confirm what will be committed
5. **Create commit**: Commit using the **required template format** (see below)
6. **Push**: Push to the current remote branch
7. **Verify**: Run `git status` to confirm clean working tree

## Commit Message Template (REQUIRED)

The commit message MUST follow this exact format:

```
<description: what changed and why>

* Modified N files:
    * path/to/file1
    * path/to/file2
    * path/to/file3
```

### Template Rules

- **Line 1**: Short description of what changed and why
- **Line 2**: Blank line (required separator)
- **Line 3**: Exactly `* Modified N files:` where N = number of staged files
- **Lines 4+**: Each staged file as `    * <path>` (4 spaces, asterisk, space, path)
- **No extra lines** after the file list
- **No Co-Authored-By** lines allowed

### Example

```
Add validation helper for form inputs

* Modified 2 files:
    * src/App.vue
    * src/utils/helper.ts
```

Note: The description should explain *what* and *why* — don't mention specific files in the description since they're listed below.

## Rules

- **Max 5 files per commit** — if more than 5 files are staged, split into multiple commits grouped by feature/module
  - **Exception: up to 10 files allowed** for minor/repetitive changes (renames, search-replace, consistent refactors across the repo)
- Never use `git add .` or `git add -A` without explicit user approval (may include sensitive files)
- Always show the user what will be committed before creating the commit
- If untracked files exist, list them and ask if they should be included

## Customization

<!-- Uncomment and configure for your project: -->
<!-- - **Excluded paths**: Add paths that should never be committed from this repo -->
<!--   e.g., NEVER commit files under `build/` or `dist/` -->
