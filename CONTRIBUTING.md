# Contributing to AWS Microservices Project Platform

Thank you for your interest in contributing to the AWS Microservices Project Immigration Platform. This document provides guidelines and best practices for contributing to the project.

---

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [Development Workflow](#development-workflow)
- [Coding Standards](#coding-standards)
- [Commit Guidelines](#commit-guidelines)
- [Pull Request Process](#pull-request-process)
- [Testing Requirements](#testing-requirements)

---

## Code of Conduct

- Be respectful and inclusive
- Provide constructive feedback
- Focus on what is best for the team
- Show empathy towards other contributors

---

## Getting Started

### Prerequisites

```bash
# Required versions
.NET SDK 8.0+
Node.js 20+
Docker 24+
Terraform 1.5+
AWS CLI v2
```

### Local Development Setup

```bash
# Clone the repository
git clone https://github.com/marcelinojackson-org/AWS.AWSMicroservicesProject.git
cd AWSMicroservicesProject

# Run setup script
./scripts/setup-local.sh

# Start local infrastructure
docker-compose up -d

# Verify setup
./scripts/verify-setup.sh
```

---

## Development Workflow

### Branching Strategy (GitFlow)

```
main           ─────●─────────────────●─────────────▶ (production)
                    │                 ▲
                    │                 │
develop        ─────●────●────●───────●─────────────▶ (integration)
                         │    ▲       ▲
                         │    │       │
feature/xxx    ──────────●────┘       │
                                      │
release/x.x    ───────────────────────┘
```

| Branch      | Purpose             | Merges Into          |
| ----------- | ------------------- | -------------------- |
| `main`      | Production code     | -                    |
| `develop`   | Integration branch  | `main` via release   |
| `feature/*` | New features        | `develop`            |
| `bugfix/*`  | Bug fixes           | `develop`            |
| `release/*` | Release preparation | `main` and `develop` |
| `hotfix/*`  | Production fixes    | `main` and `develop` |

### Feature Development Flow

1. **Create feature branch** from `develop`
   ```bash
   git checkout develop
   git pull origin develop
   git checkout -b feature/BH-123-case-status-api
   ```

2. **Develop and commit** following commit guidelines

3. **Push and create PR** to `develop`
   ```bash
   git push origin feature/BH-123-case-status-api
   ```

4. **Address review feedback**

5. **Merge after approval** (squash merge preferred)

---

## Coding Standards

### C# / .NET

- Follow [Microsoft C# Coding Conventions](https://docs.microsoft.com/en-us/dotnet/csharp/fundamentals/coding-style/coding-conventions)
- Use `async/await` for I/O operations
- Prefer LINQ over manual loops where readable
- Use nullable reference types (`#nullable enable`)

```csharp
// ✅ Good
public async Task<Result<Case>> GetCaseByIdAsync(Guid caseId, CancellationToken ct)
{
    var case = await _repository.GetByIdAsync(caseId, ct);
    return case is null
        ? Result<Case>.NotFound($"Case {caseId} not found")
        : Result<Case>.Success(case);
}

// ❌ Bad
public Case GetCaseById(Guid caseId)
{
    return _repository.GetById(caseId);
}
```

### TypeScript / Angular

- Follow [Angular Style Guide](https://angular.io/guide/styleguide)
- Use strict TypeScript settings
- Use standalone components (Angular 17+)
- Use signals where appropriate

```typescript
// ✅ Good
@Component({
  selector: 'app-case-list',
  standalone: true,
  imports: [CommonModule, MatTableModule],
  templateUrl: './case-list.component.html'
})
export class CaseListComponent {
  private readonly caseService = inject(CaseService);
  cases = signal<Case[]>([]);

  loadCases(): void {
    this.caseService.getCases()
      .pipe(takeUntilDestroyed())
      .subscribe(cases => this.cases.set(cases));
  }
}
```

### Terraform

- Use modules for reusability
- Tag all resources
- Use variables with descriptions
- Include outputs for cross-module references

```hcl
# ✅ Good
resource "aws_s3_bucket" "documents" {
  bucket = "${var.project_name}-${var.environment}-documents"

  tags = merge(var.common_tags, {
    Name        = "${var.project_name}-documents"
    Purpose     = "Document storage"
    DataClass   = "Confidential"
  })
}
```

---

## Commit Guidelines

### Commit Message Format

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types

| Type       | Description                     |
| ---------- | ------------------------------- |
| `feat`     | New feature                     |
| `fix`      | Bug fix                         |
| `docs`     | Documentation changes           |
| `style`    | Code style changes (formatting) |
| `refactor` | Code refactoring                |
| `test`     | Adding/updating tests           |
| `chore`    | Maintenance tasks               |
| `ci`       | CI/CD changes                   |

### Examples

```bash
# Feature
feat(case-api): add endpoint for case status transitions

# Bug fix
fix(document-upload): handle large file uploads correctly

Increased max file size from 10MB to 50MB.
Added chunked upload support.

Fixes #BH-456

# Documentation
docs(readme): update deployment instructions
```

---

## Pull Request Process

### PR Checklist

- [ ] Code follows project coding standards
- [ ] Unit tests added/updated (coverage >= 80%)
- [ ] Integration tests added where applicable
- [ ] Documentation updated
- [ ] No secrets or credentials committed
- [ ] PR title follows commit message format
- [ ] Linked to related issue/ticket

### PR Template

```markdown
## Description
Brief description of changes

## Type of Change
- [ ] Feature
- [ ] Bug fix
- [ ] Documentation
- [ ] Refactoring

## Testing
- [ ] Unit tests pass
- [ ] Integration tests pass
- [ ] Manual testing completed

## Screenshots (if UI changes)
<!-- Add screenshots here -->

## Related Issues
Fixes #BH-XXX
```

### Review Process

1. **Automated checks** must pass (CI, linting, tests)
2. **Code review** by at least 1 team member (2 for `main`)
3. **Approval** required before merge
4. **Squash merge** to keep history clean

---

## Testing Requirements

### Test Pyramid

```
           /\
          /  \  E2E (10%)
         /    \  Critical flows only
        /──────\
       /        \
      / Integration \  (20%)
     /   Tests      \  API contracts
    /────────────────\
   /                  \
  /    Unit Tests      \  (70%)
 /                      \  Business logic
/────────────────────────\
```

### Coverage Requirements

| Type              | Minimum Coverage   |
| ----------------- | ------------------ |
| Unit Tests        | 80%                |
| Integration Tests | Critical paths     |
| E2E Tests         | Main user journeys |

### Running Tests

```bash
# Backend unit tests
cd src/backend
dotnet test --collect:"XPlat Code Coverage"

# Frontend unit tests
cd src/frontend/aws-microservices-project-portal
npm run test:coverage

# E2E tests
npm run e2e

# All tests
./scripts/run-all-tests.sh
```

---

## Questions?

For questions about contributing, please:

1. Check existing documentation
2. Search closed issues/PRs
3. Open a discussion thread
4. Contact the team lead

---

*Thank you for contributing to AWS Microservices Project!*
