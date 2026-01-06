# WealthSimulator

An iOS app for simulating and tracking your financial future with precision and flexibility.

## Overview

WealthSimulator helps you model different financial scenarios and track your progress toward wealth goals. Whether you're planning for a mortgage, evaluating investment strategies, or optimizing your savings, this app provides the tools to visualize and adjust your financial path.

## Core Features

- **Flexible Financial Modeling** - Simulate various scenarios including:
  - Investment portfolios and returns
  - Mortgage vs. rent comparisons
  - Inflation impact over time
  - Income and expense projections

- **Progress Tracking** - Monitor real-world progress against your planned strategy

- **AI Integration** - Smart insights and recommendations based on your financial data

- **Expandable Architecture** - Modular design allows easy addition of new financial factors and calculation models

## Technology Stack

- SwiftUI
- Swift Concurrency
- AI/ML integration

## Status

🚧 Active Development

## Target Audience

Individuals planning major financial milestones (home purchase, retirement, career transitions) who want data-driven clarity on their financial future.

## Code Quality Tools

The project uses pre-commit hooks for automated code formatting and linting:

```bash
# Install pre-commit (first time setup)
brew install pre-commit
pre-commit install

# Run pre-commit hooks manually on all files
pre-commit run --all-files

# Run pre-commit on staged files only
pre-commit run

# Format Swift code (uses swift-format with 2-space indentation, 100 char line length)
swift-format --in-place --recursive WealthSimulator/

# Lint Swift code without modifications
swift-format lint --recursive WealthSimulator/
```

**Pre-commit hooks configured:**
- `swift-format` - Automatically formats Swift code per `.swift-format` config
- `swift-format-lint` - Lints Swift code for style violations
- `end-of-file-fixer` - Ensures files end with a newline
- `trailing-whitespace` - Removes trailing whitespace
- `check-yaml` - Validates YAML file syntax

**Formatting rules:**
- 2 spaces indentation (not tabs)
- 100 character line length
- File-scoped declarations default to `private`
- See `.swift-format` for complete configuration
