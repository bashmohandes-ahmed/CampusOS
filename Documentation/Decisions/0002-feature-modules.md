# ADR 0002: Feature-first module organization

- Status: Accepted
- Context: The app is expected to grow across multiple academic workflows.
- Decision: Group code by feature, then by architectural layer.
- Consequences: Feature ownership is clear; shared abstractions should be introduced only when multiple features genuinely need them.
