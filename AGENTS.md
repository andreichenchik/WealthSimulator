# [AGENTS.md](http://AGENTS.md)

This file provides guidance to coding agents when working with code in this repository.

## Project Overview

WealthSimulator is an iOS application built with SwiftUI for simulating and tracking financial futures. The app focuses on flexible financial modeling including investment portfolios, mortgage vs. rent comparisons, inflation impact analysis, and income/expense projections.

**Status**: Active Development

More info in README.md

## Architecture

The project follows a clean, modular iOS architecture designed for growth:

### Layered Structure

```
Presentation Layer (SwiftUI Views + ViewModels)
    ↓
Domain/Business Logic Layer (Financial Models, Calculators)
    ↓
Data Layer (Persistence, Services)
```

### Key Technical Details

- **Swift Concurrency Enabled**: Use async/await patterns throughout
- **SwiftUI Only**: No UIKit components if possible.
- **File Synchronization**: Xcode auto-discovers source files via PBXFileSystemSynchronizedRootGroup
- **Testing Framework**: Swift Testing (modern alternative to XCTest) - use `@Test` annotations, not `XCTestCase`
- **No External Dependencies**: Pure Apple frameworks - SwiftUI, Swift Concurrency, Swift Testing

### Planned Features

When implementing new features, consider these planned capabilities:

- Investment portfolio simulation
- Mortgage vs. rent comparison calculator
- Inflation impact analyzer
- Progress tracking against planned strategy
- AI integration for insights and recommendations

## Code Organization Principles

- Keep domain logic separate from views (follow SOLID principles reasonably)
- Use protocols/interfaces for dependencies rather than concrete implementations
- Maintain clean separation between presentation, domain, and data layers

## Detailed instructions

- Presentation layer instructions @docs/presentation-layer.md

## Platform Constraints

- **Xcode version**: 26.0+ (Swift 6.2)
- **iOS Target**: 26.2+
- **Device**: iPhone only
- **Orientation**: Portrait preferred

## Additional instructions

- Code Quality Checks @docs/code-quality-checks.md
- Available commands @docs/available-commands.md
- Prefer lsp usage @docs/prefer-lsp-usage.md

# IMPORTANT

- When asked to remember: do add a concise but complete note to AGENTS.md (not CLAUDE.md)
