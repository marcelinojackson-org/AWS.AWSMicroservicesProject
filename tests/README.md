# 🧪 Tests

All test suites for the AWS Microservices Project platform.

## Test Structure

```
tests/
├── unit/                    # Unit tests
│   ├── backend/            # .NET unit tests (xUnit)
│   └── frontend/           # Angular unit tests (Jasmine)
│
├── integration/            # Integration tests
│   └── api/               # API integration tests
│
├── e2e/                    # End-to-end tests
│   └── cypress/           # Cypress test specs
│
├── load/                   # Performance tests
│   └── k6/                # k6 load test scripts
│
└── fixtures/               # Shared test data
    └── *.json             # Test fixtures
```

## Running Tests

```bash
# All tests
./scripts/run-all-tests.sh

# Backend unit tests
cd src/backend && dotnet test

# Frontend unit tests
cd src/frontend/aws-microservices-project-portal && npm test

# Integration tests
cd tests/integration && dotnet test

# E2E tests
cd tests/e2e && npx cypress run

# Load tests
cd tests/load && k6 run load-test.js
```

## Coverage Requirements

| Type        | Target             |
| ----------- | ------------------ |
| Unit Tests  | 80%                |
| Integration | Critical paths     |
| E2E         | Main user journeys |
