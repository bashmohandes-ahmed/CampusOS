# ADR 0001: Use SwiftData for local persistence

- Status: Accepted
- Context: The first release should work offline and avoid a third-party database dependency.
- Decision: Use SwiftData for core local records.
- Consequences: Fast integration with SwiftUI and a clear path to CloudKit; schema evolution and migration tests must be added as the data model matures.
