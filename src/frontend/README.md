# 🖥️ Frontend Source Code

Angular 17+ single-page application for the Beacon Hill platform.

## Directory Structure

```
beacon-hill-portal/
├── src/
│   ├── app/
│   │   ├── core/                    # Singleton services
│   │   │   ├── auth/                # Authentication
│   │   │   ├── http/                # HTTP interceptors
│   │   │   └── guards/              # Route guards
│   │   ├── shared/                  # Reusable components
│   │   │   ├── components/
│   │   │   ├── pipes/
│   │   │   └── directives/
│   │   ├── features/                # Feature modules
│   │   │   ├── dashboard/
│   │   │   ├── case-management/
│   │   │   ├── document-center/
│   │   │   └── compliance/
│   │   └── state/                   # NgRx stores
│   ├── assets/
│   ├── environments/
│   └── styles/
├── angular.json
├── package.json
└── tsconfig.json
```

## Quick Start

```bash
cd beacon-hill-portal
npm install
npm start
# Open http://localhost:4200
```

## Testing

```bash
# Unit tests
npm test

# E2E tests
npm run e2e

# Code coverage
npm run test:coverage
```
