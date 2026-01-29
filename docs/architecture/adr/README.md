# 📋 Architecture Decision Records (ADRs)

This directory contains Architecture Decision Records documenting significant architectural decisions.

## What is an ADR?

An ADR captures an important architectural decision along with its context and consequences.

## ADR Index

| ID      | Title                                 | Status   | Date       |
| ------- | ------------------------------------- | -------- | ---------- |
| ADR-001 | Clean Architecture Pattern            | Proposed | 2026-01-29 |
| ADR-002 | CQRS with MediatR                     | Proposed | 2026-01-29 |
| ADR-003 | Database per Service                  | Proposed | 2026-01-29 |
| ADR-004 | Infrastructure as Code with Terraform | Proposed | 2026-01-29 |
| ADR-005 | Event-Driven Architecture             | Proposed | 2026-01-29 |
| ADR-006 | AI/ML Strategy                        | Proposed | 2026-01-29 |

## ADR Template

```markdown
# ADR-XXX: Title

## Status
Proposed | Accepted | Deprecated | Superseded

## Context
What is the issue that we're seeing that is motivating this decision?

## Decision
What is the change that we're proposing/making?

## Consequences
What becomes easier or harder as a result of this decision?
```

## Creating a New ADR

1. Copy the template above
2. Use next available number (ADR-XXX)
3. Fill in all sections
4. Add to index table above
5. Submit PR for review
