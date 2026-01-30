# 🧪 Testing Documentation

Documentation for testing strategy and practices.

## Contents

| Document                    | Description                            |
| --------------------------- | -------------------------------------- |
| `test-strategy.md`          | Overall testing approach               |
| `test-data-management.md`   | Test data creation and management      |
| `performance-benchmarks.md` | Performance requirements and baselines |

## Test Types

| Type            | Framework              | Location                    |
| --------------- | ---------------------- | --------------------------- |
| Unit (Backend)  | xUnit + Moq            | `/tests/unit/backend/`      |
| Unit (Frontend) | Jasmine + Karma        | `src/frontend/**/*.spec.ts` |
| Integration     | xUnit + TestContainers | `/tests/integration/`       |
| E2E             | Cypress                | `/tests/e2e/`               |
| Load            | k6                     | `/tests/load/`              |

## Running Tests

```bash
# All tests
./scripts/run-all-tests.sh

# Backend only
dotnet test src/backend/AWSMicroservicesProject.sln

# Frontend only
cd src/frontend/aws-microservices-project-portal && npm test

# E2E
npm run e2e
```
