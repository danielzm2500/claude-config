---
description: Structured feature development — requirements → design → implementation → testing
allowed-tools: Read, Write, Edit, Bash, Glob, Grep
---

Start structured feature development for: $ARGUMENTS

I'll guide this through 4 phases. We'll go one phase at a time and I'll ask for approval before proceeding to the next.

---

## Phase 1: Requirements Analysis

Before writing any code, clarify what we're building:

1. **Feature goal** (one sentence): What does the user gain?
2. **User stories**:
   - As a [user type], I want to [action] so that [benefit]
   - (List 2-4 stories)
3. **Acceptance criteria** (testable conditions that define "done"):
   - [ ] Condition 1
   - [ ] Condition 2
4. **Edge cases & error scenarios**:
   - What if the network is unavailable?
   - What if the data is empty?
   - What if permissions are denied?
5. **Out of scope** (what we're explicitly NOT building in this iteration)
6. **Dependencies**: What existing code does this touch?

*→ Output Phase 1 summary and ask: "Does this capture what you want? Any corrections before we design?"*

---

## Phase 2: Design

Propose the technical approach before touching code:

1. **Files that will change** and why
2. **New files to create** with their responsibility
3. **Data model / state shape**:
   ```dart / kotlin
   // Proposed model or state class
   ```
4. **Component/class structure**: how the layers connect
   - Flutter: Screen → BLoC/Cubit → Repository → API/DB
   - Kotlin: Screen → ViewModel → UseCase → Repository → Room/Retrofit
5. **Reuse vs new**: what existing code can we extend vs what's truly new?
6. **Breaking changes**: will this change any existing public API?
7. **Alternative approaches considered** and why this design was chosen

*→ Output Phase 2 plan and ask: "Does this design make sense? Approve to start implementing."*

---

## Phase 3: Implementation

Follow this order (important — each layer is testable before the next is built):

**For Flutter (HandyMan):**
1. Domain model / entity
2. Repository interface
3. Repository implementation (API/local)
4. BLoC events, states
5. BLoC logic
6. Screen & widgets

**For Kotlin/Compose (Tianguis Simulator):**
1. Domain model / data class
2. Repository interface
3. Room DAO + Entity (if local) or Retrofit API (if remote)
4. Repository implementation
5. Use case
6. UiState data class
7. ViewModel
8. Composable screen + components

At each step, explain **why** this order (each layer depends only on layers below it, making it independently testable).

---

## Phase 4: Testing

After implementation, cover:

1. **Unit tests** (business logic — no UI, no Android framework):
   - Flutter: BLoC tests with `bloc_test`
   - Kotlin: ViewModel tests with `kotlinx-coroutines-test`

2. **Repository tests** (with mocked data source):
   - Flutter: mocktail or mockito
   - Kotlin: Mockito or MockK

3. **UI tests** (what the user sees):
   - Flutter: `flutter_test` widget tests
   - Compose: `composeTestRule` UI tests

4. **Manual test checklist**:
   - [ ] Happy path works
   - [ ] Error state shown correctly
   - [ ] Loading state shown correctly
   - [ ] Empty state shown correctly
   - [ ] Works offline / handles network errors
   - [ ] Orientation change doesn't break state
   - [ ] Back navigation works correctly

---

*Tell me which phase to start, or just say "go" and I'll begin with Phase 1.*
