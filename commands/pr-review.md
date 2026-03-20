---
description: Full PR review — code quality, security, tests, merge checklist
allowed-tools: Bash, Read, Grep, Glob
---

Review the pull request or branch changes.

Usage:
- `/pr-review` → reviews current branch vs main
- `/pr-review <branch-name>` → reviews that branch vs main
- `/pr-review <PR-number>` → uses `gh pr diff <number>` if GitHub CLI is available

---

## Step 1: Gather Context

```bash
git log main..HEAD --oneline          # What commits are included?
git diff main...HEAD --stat           # Which files changed?
git diff main...HEAD                  # Full diff
```

---

## Review Dimensions

### 🎯 Purpose & Scope
- Is the PR focused on one concern? (A PR that does 3 things should be 3 PRs)
- Do the commit messages explain the *why* behind changes?
- Is there a description that explains what changed and why?

### ✅ Code Quality
- Correctness: logic errors, unhandled edge cases, null safety
- Readability: naming clarity, function length, nesting depth
- Performance: unnecessary rebuilds (Flutter/Compose), main thread work, memory leaks
- Follows project architecture (BLoC for Flutter, MVVM for Kotlin)
- **Explain every issue**: what's the consequence of merging it as-is?

### 🔒 Security
- No hardcoded secrets, API keys, or tokens
- Input validation at system boundaries
- Proper auth checks before sensitive operations
- See `/security-guidance` for full checklist

### 🧪 Tests
- Are tests included for new behavior?
- Do tests cover edge cases, not just the happy path?
- Flutter: widget tests + unit tests for BLoC
- Android: JUnit for ViewModel, Compose UI tests for screens
- Would these tests catch a regression if the code broke?

### 📱 Mobile-Specific
- No memory leaks (subscriptions cancelled, listeners removed)
- Lifecycle handled correctly (onPause, onStop, onDestroy)
- No unnecessary widget rebuilds (Flutter) or recompositions (Compose)
- Error states handled (network failure, empty data, permissions denied)
- Orientation changes and process death handled

### 📋 PR Health
- Commit messages follow conventional commits format?
- Breaking changes are documented?
- CLAUDE.md updated if new patterns introduced?
- No debug code, TODO comments, or commented-out code left behind

---

## Output Format

## PR Review: [branch/PR name]

**Verdict**: ✅ APPROVE | 🟡 APPROVE WITH COMMENTS | 🔴 REQUEST CHANGES

---

### 🔴 Blocking Issues (must fix before merge)
- **File:Line** — issue — **Why this matters**: consequence — **Fix**: solution

### 🟠 Non-blocking Issues (should fix soon)
- ...

### 🟡 Nitpicks (take it or leave it)
- ...

### 👍 What's Done Well
- ...

### 📊 Stats
- Files changed: X | Lines added: +X | Lines removed: -X
- Test coverage: included / missing / partial

---

**One-line summary**: [The most important thing to know about this PR]