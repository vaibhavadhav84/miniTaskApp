# Mini Tasks

Simple task manager built with Flutter demonstrating clean architecture, provider state management, and local persistence.

## Features
- View tasks with title, description preview, due date and priority
- Add / Edit / Delete tasks
- Mark tasks as completed from the list
- Filter tasks (All / Pending / Completed)
- Local persistence with sqflite and preferences via shared_preferences
- API Integration using mockapi.io 

## Architecture
- models/: data classes (Task)
- services/local/: sqflite and shared_preferences helpers
- services/:  API service (mockapi) 
- repositories/: repository layer (TaskRepository)
- providers/: provider-based state management (TaskProvider using ChangeNotifier)
- screens/: screens and widgets

## Packages used and why
- provider — lightweight and clear state management for ChangeNotifier-based flows.
- sqflite — robust local SQL DB for structured tasks and queries.
- shared_preferences — small key/value store for UI prefs
- http — API communication with mockapi.io.
- path_provider & path — to get DB file path.
- intl — date formatting for display.

## Why Provider?
Provider (with ChangeNotifier) offers a simple, testable, and scalable approach for apps this size; it's easy to refactor to Riverpod/Bloc later for more complex logic.

## Running
1. `flutter pub get`
2. `flutter run`
