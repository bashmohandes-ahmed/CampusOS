# Notifications

Reminder preferences and notification rules.

## Structure

- `Domain/Entities`: feature-owned domain entities.
- `Domain/UseCases`: application actions and business rules.
- `Domain/Repositories`: repository contracts and domain errors.
- `Data/DTOs`: data transfer objects and mapping helpers.
- `Data/Repositories`: data-source adapters and cache helpers.
- `Presentation/Views`: SwiftUI screens and empty states.
- `Presentation/ViewModels`: presentation state and view models.
- `Presentation/Components`: reusable feature UI components.
- `Presentation/Localization`: feature-specific copy and accessibility labels.

Keep feature-specific code inside this folder. Put only genuinely shared code in `CampusOS/Sources/Shared`.
