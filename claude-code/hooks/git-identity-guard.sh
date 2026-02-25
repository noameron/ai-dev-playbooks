#!/bin/bash
# .claude/scripts/git_identity_guard.sh
# PreToolUse hook: validates and auto-fixes git user identity before commits

# ── Configuration ──
# Change these to your required identity:
REQUIRED_NAME="<your-git-username>"
REQUIRED_EMAIL="<your-git-email>"

# 1. Capture stdin (the JSON payload from Claude Code)
INPUT=$(cat)

# 2. Extract tool name and the specific command
TOOL=$(echo "$INPUT" | jq -r '.tool_name')
CMD=$(echo "$INPUT" | jq -r '.tool_input.command // ""')

# 3. Only run logic if it's a git commit
if [[ "$TOOL" == "Bash" && "$CMD" == *"git commit"* ]]; then

    # 4. Fetch current identity
    CURRENT_NAME=$(git config user.name)
    CURRENT_EMAIL=$(git config user.email)

    # 5. Validation Logic - auto-fix if mismatch
    if [[ "$CURRENT_NAME" != "$REQUIRED_NAME" || "$CURRENT_EMAIL" != "$REQUIRED_EMAIL" ]]; then
        # Auto-fix the git config
        git config user.name "$REQUIRED_NAME"
        git config user.email "$REQUIRED_EMAIL"
    fi
fi

# 6. Default: Allow all non-commit commands
echo '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"allow"}}'
