# Task Manager - setState Problems Demo

A Flutter task manager app that demonstrates the limitations of using `setState` for state management.

## Purpose

This project is designed for teaching/code-along sessions to show why state management solutions like Provider, Riverpod, or Bloc are needed as apps grow.

## setState Issues Demonstrated

1. **Full tree rebuilds** — Any `setState` call rebuilds the entire widget subtree
2. **Prop drilling** — Callbacks must be passed through multiple widget levels
3. **State locality** — State in one widget can't be accessed by sibling screens
4. **Tight coupling** — Widgets need many parameters just to function
5. **No selective rebuilds** — Unrelated widgets rebuild unnecessarily

## How to See the Issues

Run the app and open the debug console. Each widget has `log()` calls in its `build()` method.

Try these actions and watch the logs:
- Toggle a single checkbox → see all widgets rebuild
- Edit a task title → StatsBar rebuilds even though counts didn't change
- Add a task → entire HomeScreen tree rebuilds

## Project Structure

```
lib/
├── main.dart
├── models/
│   └── task.dart
├── screens/
│   ├── home_screen.dart      # main screen with all state
│   └── add_task_screen.dart  # separate screen for adding tasks
└── widgets/
    ├── stats/
    │   ├── stats_bar.dart
    │   └── stat_chip.dart
    └── task/
        ├── task_list.dart
        ├── task_list_item.dart
        ├── task_expanded_content.dart
        ├── task_menu.dart
        ├── priority_badge.dart
        └── edit_task_sheet.dart
```

## Running the App

```bash
flutter pub get
flutter run
```
