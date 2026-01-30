# 🏗️ Architecture Documentation

This directory contains all architecture diagrams and Architecture Decision Records (ADRs).

## Folder Structure

- `mmd/` — Mermaid (.mmd) diagrams
- `drawio/` — DrawIO (.drawio) diagrams
- `adr/` — Architecture Decision Records

## Diagrams

| Diagram                         | File                                             | Format   |
|---------------------------------|--------------------------------------------------|----------|
| System Context                  | `mmd/System-Context-Diagram.mmd`                 | Mermaid |
| Container                       | `mmd/Container-Diagram.mmd`                      | Mermaid |
| Component                       | `mmd/Component-Diagram.mmd`                      | Mermaid |
| Code                            | `mmd/Code-Diagram.mmd`                           | Mermaid |
| User Interaction Sequence       | `mmd/User-Interaction-Sequence-Diagram.mmd`      | Mermaid |
| Internal Interactions Sequence  | `mmd/Internal-System-Interactions-Sequence-Diagram.mmd` | Mermaid |
| Database Schema ER              | `mmd/Database-Schema-ER-Diagram.mmd`             | Mermaid |
| Sample Sequence (Case Creation) | `mmd/Sample-Sequence-Diagram.md`                 | Mermaid |
| System Context (DrawIO)         | `drawio/System-Context-Diagram.drawio`           | DrawIO  |
| Code Diagram (DrawIO)           | `drawio/Code-Diagram.drawio`                     | DrawIO  |

## Architecture Decision Records

ADRs are stored in the `adr/` subdirectory. See [adr/README.md](adr/README.md) for the index.

## Diagram Format

All Mermaid diagrams use **Mermaid** syntax, which can be rendered in:
- GitHub markdown preview
- VS Code with Mermaid extension
- Any Mermaid-compatible viewer

Example:
```mermaid
graph TD
    A[Client] --> B[API Gateway]
    B --> C[Microservice]
```
