# Architecture Overview

CampusOS uses a feature-first modular layout.

```text
Presentation -> Domain <- Data
```

Presentation depends on domain contracts, not concrete storage. Data implements repository contracts. Shared code is reserved for genuinely cross-feature concerns.

## Feature layout

Each feature is nested under `CampusOS/Sources/Features/<FeatureName>/` and contains:

- `Domain/Entities`
- `Domain/UseCases`
- `Domain/Repositories`
- `Data/DTOs`
- `Data/Repositories`
- `Presentation/Views`
- `Presentation/ViewModels`
- `Presentation/Components`
- `Presentation/Localization`

## Shared code

- `Shared/Models`: SwiftData persistence models shared by multiple screens.
- `Shared/Utilities`: formatting and calculation helpers.
- `Shared/Extensions`: small cross-cutting Swift extensions.
- `Shared/DesignSystem`: reusable visual components and colors.

## Concurrency

Use structured concurrency for asynchronous work. Keep UI state isolated to the main actor and avoid sharing mutable state across actors without an explicit isolation strategy.
