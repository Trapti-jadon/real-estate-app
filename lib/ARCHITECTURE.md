# Real Estate App — Architecture

GetX + MVC with clean architecture layers. Business logic is intentionally minimal; extend each layer as features are added.

## Folder structure

```
lib/
├── main.dart                 # Bootstrap + GetMaterialApp root
├── ARCHITECTURE.md           # This file
│
├── config/                   # Environment & app config
├── bindings/                 # Global GetX bindings
│
├── core/                     # Cross-cutting concerns
│   ├── constants/
│   ├── enums/
│   ├── extensions/
│   ├── errors/
│   └── utils/
│
├── domain/                   # Entities + repository contracts
│   ├── entities/
│   └── repositories/
│
├── data/                     # Models, datasources, repo implementations
│   ├── models/
│   ├── datasources/
│   │   ├── local/
│   │   └── remote/
│   └── repositories/
│
├── dummy_data/               # Mock data for UI development
│
├── theme/                    # Colors, typography, ThemeData
│
├── routes/                   # GetX routing
│   ├── app_routes.dart       # Route name constants
│   ├── app_pages.dart        # All GetPage definitions
│   ├── admin/
│   ├── client/
│   └── middleware/
│
├── shared/
│   └── widgets/              # Reusable UI components
│       ├── buttons/
│       ├── inputs/
│       ├── loaders/
│       ├── feedback/
│       └── cards/
│
└── modules/
    ├── admin/                # Admin MVC module
    │   ├── bindings/
    │   ├── controllers/      # View logic (GetX)
    │   ├── views/            # Screens
    │   └── widgets/          # Module-specific widgets
    │
    ├── client/               # Client MVC module
    │   ├── bindings/
    │   ├── controllers/
    │   ├── views/
    │   └── widgets/
    │
    └── shared/               # Splash, auth shells, etc.
        ├── bindings/
        ├── controllers/
        └── views/
```

## MVC + GetX mapping

| Layer        | Location              | Responsibility                          |
|-------------|------------------------|-----------------------------------------|
| **Model**   | `domain/`, `data/`     | Entities, DTOs, repositories            |
| **View**    | `modules/*/views/`     | UI only                                 |
| **Controller** | `modules/*/controllers/` | State, user actions (GetX)          |
| **Binding** | `modules/*/bindings/`  | Dependency injection per route          |

## Adding a new screen

1. Add route constant in `routes/app_routes.dart`
2. Create `binding`, `controller`, `view` under the correct module
3. Register `GetPage` in `routes/admin/admin_pages.dart` or `routes/client/client_pages.dart`
4. Add module-specific widgets under `modules/<module>/widgets/`

## Clean architecture flow

```
View → Controller → Repository (domain) → RepositoryImpl (data) → DataSource
```

Controllers should depend on **repository interfaces** in `domain/`, not concrete implementations.
