---
description: Audit and update CLAUDE.md — keep it organized, accurate, and current
allowed-tools: Read, Edit, Write, Glob, Bash
---

Maintain the CLAUDE.md for this project.

Usage:
- `/claude-md` → full audit + reorganize
- `/claude-md audit` → read and report issues without changing
- `/claude-md update: <info>` → add specific new information
- `/claude-md clean` → remove outdated/redundant sections

---

## Ideal CLAUDE.md Structure for This Project

```
# Project Overview
(1-2 sentences: what does this app do, who uses it)

# Stack & Architecture
(Flutter/Dart + Kotlin/Compose, state management, key packages)

# Commands
(build, run, test, lint — exact commands that actually work)

# Code Conventions
(naming, file structure, patterns to follow)

# Architecture Patterns
(BLoC structure, MVVM structure, how layers connect)

# Things to Avoid
(anti-patterns specific to this project)

# Active Context
(current feature being built, open questions, recent decisions)
```

---

## Audit Checklist

When auditing, check:
1. **Commands**: are they still correct? Do `flutter pub get`, `gradle` paths still work?
2. **File paths**: do they still exist in the project?
3. **Patterns**: does the described architecture match what's actually in the code?
4. **Completeness**: are there patterns Claude repeatedly has to rediscover? Add them.
5. **Length**: CLAUDE.md is loaded every session — keep it under 150 lines. Cut redundancy.
6. **Contradictions**: any instructions that conflict with each other?

---

## Rules for Good CLAUDE.md Content

- **Commands only if exact** — a wrong command wastes more time than no command
- **Patterns worth naming** — if a pattern appears 3+ times in the codebase, document it
- **Active context is temporary** — mark it with `<!-- update regularly -->`
- **Don't document what's obvious** from reading the code
- **Do document non-obvious decisions** and the reasoning behind them

Show a diff of proposed changes and ask for confirmation before writing.