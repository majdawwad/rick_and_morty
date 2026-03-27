# Rick & Morty Characters App

A Flutter mobile application that displays characters from the Rick and Morty universe,
with full offline support, favorites management, pagination, dark/light themes, and custom animations.

---

## Features

-  Browse all 826+ Rick & Morty characters with infinite scroll pagination
-  Add / remove favorites with animated star button (scale animation)
-  Favorites screen with sorting by Name, Status, or Species
-  Full offline mode — SQFlite caches API pages locally
-  Dark and Light theme toggle (persists per session)
-  Clean Architecture (Uncle Bob) — domain, data, presentation fully separated
-  GetIt dependency injection
-  BLoC state management

---

##  Architecture

```
lib/
├── main.dart
├── app.dart
├── injection_container.dart
│
├── core/
│   ├── constants/app_constants.dart
│   ├── database/database_helper.dart
│   ├── error/failures.dart
│   ├── network/network_client.dart
│   └── theme/app_theme.dart
│
└── features/
    └── characters/
        ├── data/
        │   ├── datasources/
        │   │   ├── character_remote_data_source.dart
        │   │   └── character_local_data_source.dart
        │   ├── models/
        │   │   └── character_model.dart
        │   └── repositories/
        │       └── character_repository_impl.dart
        │
        ├── domain/
        │   ├── entities/
        │   │   └── character_entity.dart
        │   ├── repositories/
        │   │   └── character_repository.dart
        │   └── usecases/
        │       ├── get_characters_usecase.dart
        │       └── toggle_favorite_usecase.dart
        │
        └── presentation/
            ├── bloc/
            │   ├── character_list/
            │   │   ├── character_list_bloc.dart
            │   │   ├── character_list_event.dart
            │   │   └── character_list_state.dart
            │   └── favorites/
            │       ├── favorites_bloc.dart
            │       ├── favorites_event.dart
            │       └── favorites_state.dart
            ├── pages/
            │   ├── characters_page.dart
            │   └── favorites_page.dart
            └── widgets/
                ├── character_card.dart
                ├── favorite_button.dart
                └── status_badge.dart
```

---

##  Getting Started

### Requirements

- Flutter SDK: 3.41.6
- Dart SDK: 3.11.4

### Installation & Run

```bash
git clone https://github.com/majdawwad/rick_and_morty.git
cd rick_and_morty
flutter pub get
flutter run
```

### Build APK

```bash
flutter build apk --release
```

---

##  Dependencies

| Package               | Version  | Purpose                          |
|-----------------------|----------|----------------------------------|
| flutter_bloc          | ^8.1.3   | BLoC state management            |
| equatable             | ^2.0.5   | Value equality for states/events |
| http                  | ^1.1.0   | REST API calls                   |
| sqflite               | ^2.3.0   | SQLite local database            |
| path                  | ^1.8.3   | Database path resolution         |
| cached_network_image  | ^3.3.0   | Image loading & disk caching     |
| get_it                | ^7.6.4   | Dependency injection             |
| flutter_animate       | ^4.3.0   | Card entry animations            |

---

##  API

Public [Rick and Morty REST API](https://rickandmortyapi.com/documentation/)

- Base URL: `https://rickandmortyapi.com/api`
- Characters endpoint: `GET /character?page={n}`
- Returns 20 characters per page, 42 pages total (826 characters)

---

##  Database Schema

### `cached_characters`
Stores paginated API responses for offline access.

| Column        | Type    |
|---------------|---------|
| id            | INTEGER |
| name          | TEXT    |
| status        | TEXT    |
| species       | TEXT    |
| type          | TEXT    |
| gender        | TEXT    |
| origin_name   | TEXT    |
| location_name | TEXT    |
| image         | TEXT    |
| page          | INTEGER |

### `favorite_characters`
Stores user-selected favorites.

| Column        | Type    |
|---------------|---------|
| id            | INTEGER |
| name          | TEXT    |
| status        | TEXT    |
| species       | TEXT    |
| type          | TEXT    |
| gender        | TEXT    |
| origin_name   | TEXT    |
| location_name | TEXT    |
| image         | TEXT    |
| added_at      | INTEGER |

---

##  Screenshots

| Characters Screen | Favorites Screen |
|---|---|
| Dark & Light theme support | Sort by Name / Status / Species |
