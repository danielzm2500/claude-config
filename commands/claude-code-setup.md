---
description: Project scaffolding — structure, configs, and boilerplate for Flutter or Kotlin features
allowed-tools: Bash, Write, Edit, Read, Glob
---

Scaffold or configure based on: $ARGUMENTS

Options:
- `flutter <feature-name>` — Flutter feature scaffold (BLoC + Repository + Model + Tests)
- `kotlin <feature-name>` — Kotlin/Compose scaffold (ViewModel + Repository + Room + Tests)
- `audit` — Analyze current project structure and suggest improvements
- `ci` — GitHub Actions CI/CD config for Flutter/Android

---

## Flutter Feature Scaffold (`flutter <name>`)

Creates full feature-first structure:
```
lib/features/<name>/
  data/
    models/<name>_model.dart          # JSON-serializable data model
    repositories/<name>_repository.dart  # Implementation
  domain/
    entities/<name>_entity.dart       # Pure domain object
    repositories/<name>_repository.dart  # Abstract interface
    usecases/get_<name>_usecase.dart   # Single-responsibility use case
  presentation/
    bloc/<name>_bloc.dart             # BLoC with events + states
    bloc/<name>_event.dart
    bloc/<name>_state.dart
    screens/<name>_screen.dart        # Screen widget
    widgets/<name>_widget.dart        # Reusable sub-widgets

test/features/<name>/
  bloc/<name>_bloc_test.dart          # BLoC unit tests
  data/<name>_repository_test.dart    # Repository tests with mocks
```

Each file gets:
- Proper imports
- Class structure with TODO comments for implementation
- Boilerplate (copyWith, props, fromJson, toJson where applicable)
- **Comments explaining why each piece exists**

---

## Kotlin Feature Scaffold (`kotlin <name>`)

Creates full MVVM + Clean Architecture structure:
```
app/src/main/java/com/<package>/<name>/
  data/
    local/
      <Name>Dao.kt          # Room DAO with basic CRUD
      <Name>Entity.kt       # Room entity
    remote/
      <Name>Api.kt          # Retrofit interface
      <Name>Dto.kt          # Data transfer object
    repository/
      <Name>RepositoryImpl.kt  # Implementation
  domain/
    model/
      <Name>.kt             # Domain model
    repository/
      <Name>Repository.kt   # Abstract interface
    usecase/
      Get<Name>UseCase.kt   # Use case

  presentation/
    <Name>Screen.kt         # Composable screen
    <Name>ViewModel.kt      # ViewModel with StateFlow
    <Name>UiState.kt        # Sealed class for UI states

app/src/test/java/com/<package>/<name>/
  <Name>ViewModelTest.kt    # ViewModel tests with coroutines
  <Name>RepositoryTest.kt   # Repository tests with MockK
```

---

## Project Audit (`audit`)

Scan the current project and report:
1. Files that are too large (> 300 lines) and should be split
2. Features without test coverage
3. Missing layers (e.g., use cases, domain models)
4. Code that doesn't follow the established architecture pattern
5. Unused files or dead code

---

## CI/CD Setup (`ci`)

Generate `.github/workflows/`:
- `flutter-ci.yml` — analyze, test, build APK on push
- `android-ci.yml` — lint, test, build release AAB on push

After scaffolding, show:
1. What was created
2. What TODOs need to be filled in (in priority order)
3. Which file to edit first to get something running
