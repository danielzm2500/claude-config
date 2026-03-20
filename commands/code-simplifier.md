---
description: Detect high cyclomatic complexity and suggest simplifications (Flutter + Kotlin)
allowed-tools: Read, Grep, Glob, Bash
---

Analyze for complexity and simplification opportunities: $ARGUMENTS
(If no argument, ask which file or feature to analyze)

Stack: Flutter/Dart (HandyMan) and Kotlin/Jetpack Compose (Tianguis Simulator).

---

### What to Measure

**Cyclomatic Complexity** — count decision points per function:
- Each `if`, `else if`, `when` branch, `for`, `while`, `catch`, `&&`, `||` adds 1
- Score > 7: flag for simplification. Score > 15: critical refactor needed

**Nesting Depth** — flag blocks nested > 3 levels deep

**Function Length** — flag functions > 30 lines, composables > 40 lines

**Code Duplication** — identify repeated logic blocks (> 5 similar lines)

**God Classes** — classes doing too many unrelated things (> 5 public responsibilities)

**Magic Numbers** — unexplained numeric/string constants

---

### Flutter-Specific Complexity Smells
- Widget tree depth > 4 levels without extraction → extract to named widgets
- `build()` method > 40 lines → split into smaller widgets
- `setState()` wrapping too many operations
- Multiple `BlocBuilder`s nested inside each other

### Kotlin/Compose-Specific Complexity Smells
- Composable functions > 40 lines → split into focused composables
- `when` expressions with > 5 branches → consider sealed class + polymorphism
- ViewModel with > 200 lines → split responsibilities
- Long `LaunchedEffect` blocks → extract to use cases

---

### For Each Finding, Show:

1. **The complex code** (with complexity score)
2. **Why it's risky**: harder to test, easy to introduce bugs, hard to read
3. **The simplified version** with the technique used:
   - Early return / guard clauses
   - Extract method/function
   - Replace conditional with polymorphism
   - Strategy pattern
   - Decompose widget tree
   - Use Kotlin scope functions or Dart extension methods

---

End with:

## Complexity Report
| Function/Widget | Complexity | Lines | Priority |
|---|---|---|---|
| ... | ... | ... | 🔴/🟠/🟡 |

**Overall Grade**: A / B / C / D / F

**Refactoring Roadmap** (ordered by impact):
1. ...
2. ...
3. ...