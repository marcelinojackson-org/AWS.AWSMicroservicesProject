# ⚙️ Backend Source Code

.NET Core 8 microservices for the Beacon Hill platform.

## Solution Structure

```
backend/
├── BeaconHill.sln                   # Solution file
│
├── services/                        # Microservices (APIs)
│   ├── CaseManagement.API/          # Case lifecycle management
│   ├── DocumentProcessing.API/      # Document upload & AI processing
│   └── ComplianceTax.API/           # Compliance & tax calculations
│
├── shared/                          # Shared libraries
│   ├── BeaconHill.Common/           # Utilities, DTOs, extensions
│   ├── BeaconHill.Domain/           # Domain models, events
│   └── BeaconHill.Infrastructure/   # Data access, messaging
│
└── functions/                       # AWS Lambda functions
    └── BeaconHill.Lambdas/          # Serverless functions
```

## Architecture

Each service follows **Clean Architecture**:

```
ServiceName.API/
├── Controllers/           # HTTP endpoints
├── Middleware/            # Error handling, logging
└── Program.cs             # DI and configuration

ServiceName.Application/
├── Commands/              # Write operations (CQRS)
├── Queries/               # Read operations (CQRS)
├── Validators/            # FluentValidation
└── Behaviors/             # MediatR pipeline

ServiceName.Domain/
├── Entities/              # Domain models
├── ValueObjects/          # Immutable types
└── Events/                # Domain events

ServiceName.Infrastructure/
├── Persistence/           # EF Core / DynamoDB
└── Messaging/             # SNS/SQS clients
```

## Quick Start

```bash
# Restore packages
dotnet restore

# Build all services
dotnet build

# Run a specific service
dotnet run --project services/CaseManagement.API

# Run tests
dotnet test
```

## Technologies

- .NET 8
- Entity Framework Core 8
- MediatR
- FluentValidation
- AutoMapper
- xUnit + Moq
