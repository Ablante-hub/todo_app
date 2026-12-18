# Flutter To-Do List App

A 2-screen Flutter To-Do List app built with Material 3 theming, `go_router` navigation, and `flutter_riverpod` state management.

## Features
- **Add** a new to-do item (title required, optional description)
- **Mark done** / undone with checkbox and strike through animation/styling
- **Delete with Undo** via a `SnackBar` action
- **Edit** an existing to-do item from the details screen

## AI Usage & Justification
AI (Gemini) was used as a coding and troubleshooting assistant to:
1. Troubleshoot Windows Flutter SDK setup and `PATH` configuration issues.
2. Scaffold the feature-first folder structure (`domain`, `providers`, `widgets`) and boilerplate for `go_router` and `flutter_riverpod`.
3. Resolve Flutter 3.50 analyzer warnings (`material_ui` migration and `IndexedWidgetBuilder` signature).

All generated code was reviewed, tested locally on Chrome, and adjusted to meet the assignment requirements before submission.
