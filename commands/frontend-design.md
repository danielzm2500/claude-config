---
description: UI/UX patterns and design system guidance for Flutter (HandyMan) and Compose (Tianguis)
allowed-tools: Read, Glob, Write, Edit
---

Provide UI/UX and design system guidance for: $ARGUMENTS

Stack: Flutter/Dart (HandyMan app) and Kotlin/Jetpack Compose (Tianguis Simulator).

---

## Flutter UI Patterns (HandyMan)

### Component Structure
- Extract widgets when `build()` exceeds 40 lines or a subtree has a clear purpose
- Prefer `const` constructors — they skip rebuilds entirely
- Use `StatelessWidget` by default; only `StatefulWidget` when local ephemeral state is needed
- Screen → Section widgets → Atomic widgets (single responsibility each)

### Material 3 & Theming
- Use `Theme.of(context).colorScheme.*` — never hardcode colors
- Use `Theme.of(context).textTheme.*` — never hardcode font sizes
- Define custom tokens as extensions on `ColorScheme` / `TextTheme`
- Spacing: use consistent multiples (4, 8, 12, 16, 24, 32dp)

### Responsiveness
- `LayoutBuilder` for component-level breakpoints
- `MediaQuery.of(context).size` for screen-level decisions
- `Flexible` and `Expanded` over fixed sizes where possible

### Accessibility
- All interactive elements: `Semantics` widget with meaningful labels
- Touch targets ≥ 48×48dp (use `InkWell` with padding, not GestureDetector on tiny widgets)
- Color contrast ≥ 4.5:1 for normal text, 3:1 for large text
- Test with TalkBack

### State & Loading
- Every screen needs 4 states: loading, data, empty, error — design all of them
- Use `AnimatedSwitcher` or `AnimatedSize` for smooth state transitions
- Skeleton loaders > spinners for content areas

---

## Jetpack Compose UI Patterns (Tianguis Simulator)

### Composable Design
- Keep composables focused: one visual purpose per composable
- State hoisting: composables receive data + callbacks, never touch ViewModel directly
- `remember` for UI-only state; `rememberSaveable` for state surviving config changes
- Mark stable data classes with `@Stable` or `@Immutable` to avoid recomposition

### Modifier Chain Order (matters!)
```kotlin
Modifier
  .size() / .fillMaxWidth()   // 1. size
  .padding()                  // 2. external spacing
  .background()               // 3. background (respects size)
  .padding()                  // 4. internal padding (optional second padding)
  .clickable()                // 5. interaction last
```

### Material 3 & Theming
- Use `MaterialTheme.colorScheme.*` — never hardcode colors
- Use `MaterialTheme.typography.*` for text styles
- Define your design tokens as a `CompositionLocal`

### Adaptive Layouts
- Use `WindowSizeClass` to distinguish compact/medium/expanded
- `LazyColumn`/`LazyRow` for all scrollable lists (never `Column` in `ScrollableColumn`)

### Accessibility
- `contentDescription` on all images and icon buttons
- `Modifier.semantics { }` for custom accessibility behavior
- Touch targets ≥ 48dp

---

## Universal Design Principles

1. **Consistency over creativity** — use design tokens, not one-off values
2. **Progressive disclosure** — show complexity only when needed
3. **Thumb zones** — primary actions in bottom 40% of screen on mobile
4. **Error states are not optional** — design them alongside the happy path
5. **Performance = UX** — 60fps is a design requirement, not an engineering concern
6. **Empty states tell a story** — don't show a blank screen, explain what goes there

---

For the component/screen you specified, provide:
1. Recommended component structure (with code)
2. Design token usage
3. Accessibility checklist for this specific component
4. Common pitfalls for this type of UI in Flutter/Compose
5. One alternative approach and why you'd choose one over the other