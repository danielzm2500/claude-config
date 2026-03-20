---
description: Structured code review with quality scoring (Flutter + Kotlin)
allowed-tools: Read, Grep, Glob, Bash
---

Perform a structured code review on: $ARGUMENTS
(If no argument, run `git diff HEAD~1` to review the latest commit)

Stack: Flutter/Dart (HandyMan) and Kotlin/Jetpack Compose (Tianguis Simulator).

Review across these dimensions — for each issue, explain **why** it matters, not just what to change:

### 1. Correctness
- Logic errors and off-by-one issues
- Null safety violations (Dart: `!` operator abuse, Kotlin: `!!` overuse)
- Unhandled edge cases and error states
- Race conditions or improper async/coroutine usage

### 2. Readability
- Naming clarity (does the name reveal intent?)
- Function/method length (> 30 lines is a smell)
- Nesting depth (> 3 levels is hard to follow)
- Comments explaining *why*, not *what*

### 3. Performance
- Flutter: unnecessary widget rebuilds (setState scope too wide, missing const)
- Compose: unnecessary recompositions (unstable parameters, wrong remember usage)
- Memory leaks: StreamSubscriptions not cancelled, listeners not removed
- Expensive operations on the main thread

### 4. Architecture & Patterns
- Does this follow the established pattern? (Flutter: BLoC/Cubit; Android: MVVM)
- Is UI logic leaking into business logic?
- Are dependencies going in the right direction?

### 5. Testability
- Can this be unit tested without mocking half the world?
- Are side effects isolated?

### 6. Security (quick check)
- Any obvious hardcoded secrets or unsafe patterns?

### 7. Idiomatic Code
- Flutter: uses const constructors, proper widget composition
- Kotlin: uses scope functions, data classes, sealed classes where appropriate
- Dart: uses extension methods, cascade notation, collection operators

---

Output format:

## Quality Score: XX/100

### ✅ What's Well Done
- ...

### 🔴 Critical (must fix before merge)
- **Line XX** — `code snippet` — [issue] — **Why**: [consequence] — Fix: [solution]

### 🟠 Important (should fix)
- ...

### 🟡 Suggestions (nice to have)
- ...

### 📋 Summary
2-3 sentence overall assessment including the biggest risk if merged as-is.