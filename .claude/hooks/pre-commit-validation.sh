#!/bin/bash

set -o pipefail

# Read stdin into variable for jq processing
INPUT=$(cat)

# Skip git commit check if FORCE_VALIDATION is set
if ! echo "$INPUT" | jq -e '.tool_input.command | contains("git commit")' > /dev/null 2>&1; then
    exit 0
fi

# Run validation for git commits
make validate | tee .claude/hooks/pre-commit-validation/validation.log
