---
description: Generate a conventional commit message from staged changes
allowed-tools: Bash
---

Generate a conventional commit for the current staged changes.

## Steps

1. Run `git diff --cached --stat` to see what's staged
2. Run `git diff --cached` for the full diff
3. If nothing staged, run `git status` and suggest what to add

## Analyze and determine:

**Type** (choose one):
- `feat` — new feature visible to users
- `fix` — bug fix
- `refactor` — code restructure, no behavior change
- `perf` — performance improvement
- `test` — adding or fixing tests
- `style` — formatting, no logic change
- `docs` — documentation only
- `chore` — build scripts, dependencies, config
- `ci` — CI/CD pipeline changes

**Scope** (infer from changed files, e.g.):
- Flutter files → `ui`, `bloc`, `repo`, `auth`, `navigation`, `handyman`
- Kotlin/Compose files → `compose`, `viewmodel`, `room`, `tianguis`
- Both → omit scope or use `core`

**Subject line rules:**
- ≤ 72 characters
- Imperative mood: "add feature" not "added feature" or "adding feature"
- No period at the end
- Focus on **what changed from the user's perspective**, not implementation detail

## Output the commit message in this format:

```
type(scope): short description

- More detail about what changed and why (optional, add if non-obvious)
- Second detail if needed

BREAKING CHANGE: description (only if applicable)
Closes #XX (only if applicable)
```

## Then ask:
"Does this commit message look right? Reply 'yes' to commit, or tell me what to change."

Wait for confirmation before running `git commit`.

**Why conventional commits matter**: they enable automatic changelogs, semantic versioning, and make `git log` readable at a glance. The format is machine-parseable for CI tools.