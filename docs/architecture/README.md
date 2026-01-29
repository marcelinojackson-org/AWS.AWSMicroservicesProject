# 🏗️ Architecture Documentation

This directory contains all architecture diagrams and Architecture Decision Records (ADRs).

## Diagrams

| Diagram           | File                          | Purpose                        |
| ----------------- | ----------------------------- | ------------------------------ |
| Business Context  | `Business-Context-Diagram.md` | System in business environment |
| C4 System Context | `C4-System-Context.md`        | High-level system view         |
| C4 Container      | `C4-Container-Diagram.md`     | Microservices and data stores  |
| C4 Component      | `C4-Component-Diagram.md`     | Internal service structure     |
| Sequence Diagrams | `Sequence-Diagrams.md`        | Runtime interactions           |
| Activity Diagrams | `Activity-Diagrams.md`        | Process workflows              |
| State Diagrams    | `State-Diagrams.md`           | State machines                 |
| ER Diagrams       | `ER-Diagrams.md`              | Data model                     |
| DFD Diagrams      | `DFD-Diagrams.md`             | Data flow                      |

## Architecture Decision Records

ADRs are stored in the `adr/` subdirectory. See [adr/README.md](adr/README.md) for the index.

## Diagram Format

All diagrams use **Mermaid** syntax, which can be rendered in:
- GitHub markdown preview
- VS Code with Mermaid extension
- Any Mermaid-compatible viewer

Example:
```mermaid
graph TD
    A[Client] --> B[API Gateway]
    B --> C[Microservice]
```
