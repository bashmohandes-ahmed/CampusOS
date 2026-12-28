# CampusOS

A modular academic productivity app for Apple platforms, built with Swift 6, SwiftUI, and SwiftData.

CampusOS is an offline-first foundation for organizing courses, assignments, study plans, notes, goals, and academic progress.

## Implemented in this foundation

- Dashboard showing course and pending-task counts
- Create and delete courses
- Create, complete, and delete tasks with due dates
- Local persistence for core records using SwiftData
- Appearance and reminder preference toggles
- Modular feature scaffolding for the remaining academic workflows
- Unit tests, architecture notes, and a GitHub Actions workflow

> The feature folders for exams, grades, notes, habits, goals, analytics, and notifications currently provide architectural foundations and starter screens. Their complete workflows are planned, not yet implemented.

## Technology

- Swift 6
- SwiftUI
- SwiftData
- Swift Testing
- XcodeGen

## Requirements

- macOS with Xcode 16 or later
- iOS 17+
- XcodeGen (`brew install xcodegen`)

## Run locally

```bash
xcodegen generate
open CampusOS.xcodeproj
```

Select an iPhone simulator and run the `CampusOS` scheme.

## Repository structure

```text
CampusOS/
├── CampusOS/
│   ├── Sources/
│   │   ├── App/
│   │   │   ├── CampusOSApp.swift
│   │   │   └── RootTabView.swift
│   │   ├── Shared/
│   │   │   ├── DesignSystem/
│   │   │   ├── Extensions/
│   │   │   ├── Models/
│   │   │   └── Utilities/
│   │   └── Features/
│   │       ├── Dashboard/
│   │       ├── Courses/
│   │       ├── Schedule/
│   │       ├── Tasks/
│   │       ├── Exams/
│   │       ├── Grades/
│   │       ├── Notes/
│   │       ├── Habits/
│   │       ├── Goals/
│   │       ├── Analytics/
│   │       ├── Notifications/
│   │       └── Settings/
│   │
│   │   Each feature contains:
│   │   ├── Domain/
│   │   │   ├── Entities/
│   │   │   ├── UseCases/
│   │   │   └── Repositories/
│   │   ├── Data/
│   │   │   ├── DTOs/
│   │   │   └── Repositories/
│   │   └── Presentation/
│   │       ├── Views/
│   │       ├── ViewModels/
│   │       ├── Components/
│   │       └── Localization/
│   └── Resources/
├── CampusOSTests/
│   ├── Unit/
│   └── Integration/
├── Documentation/
│   ├── Architecture/
│   └── Decisions/
├── Scripts/
├── .github/workflows/
├── project.yml
├── README.md
├── LICENSE
└── CONTRIBUTING.md
```

## Architecture

Each feature is organized independently:

- **Domain** — entities, use cases, and repository contracts.
- **Data** — DTOs, mapping, and local data adapters.
- **Presentation** — SwiftUI views, view models, components, and copy.
- **Shared** — app-wide models, utilities, extensions, and design primitives.

The current release uses SwiftData for local persistence of tasks, courses, and notes. CloudKit sync, scheduled notifications, richer calendar editing, and full analytics are future work.

## Tests

```bash
xcodebuild test -scheme CampusOS -destination 'platform=iOS Simulator,name=iPhone 16'
```

If that simulator is not installed in your Xcode, list the available
ones with `xcrun simctl list devices available` and substitute a name.
The suite covers GPA calculation (simple and credit-weighted), safe
collection subscripting, date formatting/study-week helpers, and
`TaskItem` defaults.

## Roadmap

- [ ] Complete weekly timetable editor and recurring sessions
- [ ] Exam countdowns and scheduled local notifications
- [ ] GPA calculator with configurable grading scales
- [ ] Rich notes, attachments, and search
- [ ] Habit streaks and goal milestones
- [ ] Charts and study analytics
- [ ] Arabic and English localization
- [ ] CloudKit sync and conflict handling
- [ ] Widgets and Shortcuts integration
- [ ] Accessibility and UI automation audit

## License

**All rights reserved.** This repository is distributed under the CampusOS Proprietary License. Viewing the public repository is permitted, but copying, modifying, redistributing, publishing, or commercially using its materials requires prior written permission. See [LICENSE](LICENSE).
