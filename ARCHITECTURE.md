# 🏗️ Beacon Hill Platform - Architecture Overview

> This document provides a high-level overview of the Beacon Hill Immigration Platform architecture. For detailed diagrams, see the [docs/architecture/](docs/architecture/) directory.

---

## Table of Contents

- [Architecture Principles](#architecture-principles)
- [System Overview](#system-overview)
- [Microservices Architecture](#microservices-architecture)
- [Data Architecture](#data-architecture)
- [Integration Architecture](#integration-architecture)
- [Security Architecture](#security-architecture)
- [Deployment Architecture](#deployment-architecture)

---

## Architecture Principles

### 1. Cloud-Native First
- Designed for AWS from the ground up
- Leverage managed services over self-hosted
- Auto-scaling and high availability by default

### 2. Microservices & Domain-Driven Design
- Services aligned with business domains
- Loose coupling, high cohesion
- Each service owns its data

### 3. Event-Driven Architecture
- Asynchronous communication where appropriate
- Event sourcing for audit trails
- CQRS for complex domains

### 4. Security by Design
- Zero-trust networking
- Encryption at rest and in transit
- Principle of least privilege

### 5. Observable Systems
- Distributed tracing (X-Ray)
- Centralized logging (CloudWatch)
- Metrics and alerting

---

## System Overview

```
                                     ┌─────────────────┐
                                     │   CloudFront    │
                                     │   (CDN + WAF)   │
                                     └────────┬────────┘
                                              │
                         ┌────────────────────┼────────────────────┐
                         │                    │                    │
                         ▼                    ▼                    ▼
                  ┌─────────────┐      ┌─────────────┐      ┌─────────────┐
                  │   S3        │      │ API Gateway │      │  Cognito    │
                  │  (Angular)  │      │   (REST)    │      │  (Auth)     │
                  └─────────────┘      └──────┬──────┘      └─────────────┘
                                              │
                                              ▼
                  ┌───────────────────────────────────────────────────────┐
                  │                    VPC (Private)                       │
                  │  ┌─────────────────────────────────────────────────┐  │
                  │  │              Application Load Balancer           │  │
                  │  └─────────────────────┬───────────────────────────┘  │
                  │                        │                              │
                  │     ┌──────────────────┼──────────────────┐          │
                  │     │                  │                  │          │
                  │     ▼                  ▼                  ▼          │
                  │  ┌──────┐          ┌──────┐          ┌──────┐        │
                  │  │ Case │          │ Doc  │          │Compli│        │
                  │  │ Mgmt │          │ Proc │          │ance  │        │
                  │  │ API  │          │ API  │          │ API  │        │
                  │  └──┬───┘          └──┬───┘          └──┬───┘        │
                  │     │                 │                 │            │
                  │     │     ┌───────────┼───────────┐     │            │
                  │     │     │           │           │     │            │
                  │     ▼     ▼           ▼           ▼     ▼            │
                  │  ┌──────────┐    ┌─────────┐   ┌──────────┐          │
                  │  │ Aurora   │    │DynamoDB │   │ Aurora   │          │
                  │  │PostgreSQL│    │   + S3  │   │PostgreSQL│          │
                  │  └──────────┘    └─────────┘   └──────────┘          │
                  │                                                       │
                  └───────────────────────────────────────────────────────┘
```

---

## Microservices Architecture

### Service Decomposition

| Service                 | Domain            | Database          | Key Responsibilities                    |
| ----------------------- | ----------------- | ----------------- | --------------------------------------- |
| **Case Management**     | Immigration Cases | Aurora PostgreSQL | Case lifecycle, applicants, assignments |
| **Document Processing** | Documents & AI    | DynamoDB + S3     | Upload, OCR, classification, extraction |
| **Compliance & Tax**    | Compliance        | Aurora + DynamoDB | Rules engine, tax calculations, audits  |

### Clean Architecture (Per Service)

```
┌─────────────────────────────────────────────────────────────┐
│                          API Layer                          │
│  Controllers, Middleware, Filters, Request/Response Models  │
└─────────────────────────────────┬───────────────────────────┘
                                  │
                                  ▼
┌─────────────────────────────────────────────────────────────┐
│                      Application Layer                       │
│   Commands, Queries, Handlers, Validators, Mappings         │
│                    (MediatR + CQRS)                         │
└─────────────────────────────────┬───────────────────────────┘
                                  │
                                  ▼
┌─────────────────────────────────────────────────────────────┐
│                        Domain Layer                          │
│     Entities, Value Objects, Domain Events, Interfaces      │
│                  (No external dependencies)                  │
└─────────────────────────────────┬───────────────────────────┘
                                  │
                                  ▼
┌─────────────────────────────────────────────────────────────┐
│                    Infrastructure Layer                      │
│    EF Core, AWS SDK, Messaging, External API Clients        │
└─────────────────────────────────────────────────────────────┘
```

### Inter-Service Communication

```
┌─────────────────────────────────────────────────────────────────────┐
│                    Communication Patterns                            │
├─────────────────────────────────────────────────────────────────────┤
│                                                                      │
│  Synchronous (HTTP/REST):                                           │
│  ├── Client → API Gateway → Service                                 │
│  └── Service → Service (via internal ALB)                           │
│                                                                      │
│  Asynchronous (Events):                                             │
│  ├── Service → SNS Topic → SQS Queue → Service                      │
│  ├── Service → MSK (Kafka) → Service                                │
│  └── S3 Event → Lambda → Service                                    │
│                                                                      │
│  Orchestration (Workflows):                                         │
│  └── Step Functions → Lambda/ECS Tasks → Services                   │
│                                                                      │
└─────────────────────────────────────────────────────────────────────┘
```

---

## Data Architecture

### Database Strategy

| Database                | Type         | Use Case                                           | Services              |
| ----------------------- | ------------ | -------------------------------------------------- | --------------------- |
| **Aurora PostgreSQL**   | Relational   | Structured data, complex queries, transactions     | Case Mgmt, Compliance |
| **DynamoDB**            | NoSQL        | High-throughput, flexible schema, key-value access | Document Processing   |
| **ElastiCache (Redis)** | Cache        | Session storage, API caching                       | All services          |
| **S3**                  | Object Store | Documents, images, ML models                       | Document Processing   |

### Data Flow

```
┌─────────────────────────────────────────────────────────────────────┐
│                         Data Flow Diagram                            │
├─────────────────────────────────────────────────────────────────────┤
│                                                                      │
│   [User] ──Upload──▶ [API Gateway] ──▶ [Doc Processing API]        │
│                                              │                       │
│                                              ▼                       │
│                                        [S3 Raw Bucket]               │
│                                              │                       │
│                                              ▼                       │
│                                   [Step Function Workflow]           │
│                                              │                       │
│                    ┌─────────────┬──────────┴──────────┐            │
│                    ▼             ▼                     ▼            │
│              [Textract]    [Comprehend]          [Custom ML]        │
│                    │             │                     │            │
│                    └─────────────┴──────────┬──────────┘            │
│                                             ▼                        │
│                                       [DynamoDB]                     │
│                                       (Extracted)                    │
│                                             │                        │
│                                             ▼                        │
│                                    [SNS Notification]                │
│                                             │                        │
│                          ┌──────────────────┴──────────────┐        │
│                          ▼                                 ▼        │
│                   [Case Mgmt API]                  [Compliance API]  │
│                          │                                 │        │
│                          ▼                                 ▼        │
│                    [Aurora DB]                       [Aurora DB]    │
│                                                                      │
└─────────────────────────────────────────────────────────────────────┘
```

---

## Integration Architecture

### External Integrations

| System                | Integration Type | Purpose                  |
| --------------------- | ---------------- | ------------------------ |
| USCIS                 | API (Simulated)  | Case status verification |
| IRS                   | API (Simulated)  | Tax data validation      |
| Document Verification | Third-party API  | Identity verification    |
| Email Service         | AWS SES          | Notifications            |

### Event-Driven Integration

```
                    ┌─────────────────────────────────────┐
                    │           Amazon MSK (Kafka)         │
                    │                                      │
                    │  Topics:                             │
                    │  ├── case-events                     │
                    │  ├── document-events                 │
                    │  └── compliance-events               │
                    │                                      │
                    └───────────────┬─────────────────────┘
                                    │
              ┌─────────────────────┼─────────────────────┐
              │                     │                     │
              ▼                     ▼                     ▼
        ┌──────────┐          ┌──────────┐          ┌──────────┐
        │ Analytics│          │ Audit    │          │ Reporting│
        │ Service  │          │ Logger   │          │ Service  │
        └──────────┘          └──────────┘          └──────────┘
```

---

## Security Architecture

### Defense in Depth

```
┌─────────────────────────────────────────────────────────────────────┐
│                      Security Layers                                 │
├─────────────────────────────────────────────────────────────────────┤
│                                                                      │
│  Layer 1: Edge Security                                             │
│  ├── AWS WAF (Web Application Firewall)                             │
│  ├── CloudFront (DDoS protection)                                   │
│  └── Rate limiting at API Gateway                                   │
│                                                                      │
│  Layer 2: Network Security                                          │
│  ├── VPC with private subnets                                       │
│  ├── Security groups (least privilege)                              │
│  ├── NACLs for subnet isolation                                     │
│  └── VPC endpoints (no internet exposure)                           │
│                                                                      │
│  Layer 3: Identity & Access                                         │
│  ├── Cognito (user authentication)                                  │
│  ├── IAM roles (service-to-service)                                 │
│  └── JWT validation at API Gateway                                  │
│                                                                      │
│  Layer 4: Data Security                                             │
│  ├── Encryption at rest (KMS)                                       │
│  ├── Encryption in transit (TLS 1.3)                                │
│  ├── Secrets Manager for credentials                                │
│  └── Field-level encryption for PII                                 │
│                                                                      │
│  Layer 5: Application Security                                      │
│  ├── Input validation                                               │
│  ├── OWASP Top 10 protections                                       │
│  ├── Dependency scanning                                            │
│  └── Container image scanning                                       │
│                                                                      │
└─────────────────────────────────────────────────────────────────────┘
```

### IAM Roles

| Role                      | Purpose                     | Permissions                        |
| ------------------------- | --------------------------- | ---------------------------------- |
| `ECSTaskRole-CaseMgmt`    | Case Management service     | Aurora, SNS publish, X-Ray         |
| `ECSTaskRole-DocProc`     | Document Processing service | S3, DynamoDB, Textract, Comprehend |
| `ECSTaskRole-Compliance`  | Compliance service          | Aurora, DynamoDB, SNS publish      |
| `LambdaRole-DocProcessor` | Document processing Lambda  | S3, Textract, DynamoDB             |

---

## Deployment Architecture

### Multi-Environment Strategy

```
┌─────────────────────────────────────────────────────────────────────┐
│                    Environment Topology                              │
├─────────────────────────────────────────────────────────────────────┤
│                                                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │                    Production (us-east-1)                    │   │
│  │  ├── Multi-AZ deployment                                     │   │
│  │  ├── Aurora with read replicas                               │   │
│  │  ├── ECS with auto-scaling (2-10 tasks)                      │   │
│  │  └── CloudFront global distribution                          │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                              ▲                                       │
│                              │ Promotion                             │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │                    Staging (us-east-1)                       │   │
│  │  ├── Production-like configuration                           │   │
│  │  ├── E2E and load testing                                    │   │
│  │  └── Manual approval gate                                    │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                              ▲                                       │
│                              │ Auto-deploy                           │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │                    Development (us-east-1)                   │   │
│  │  ├── Single-AZ (cost optimization)                           │   │
│  │  ├── Smaller instance sizes                                  │   │
│  │  └── Auto-deploy from develop branch                         │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                      │
└─────────────────────────────────────────────────────────────────────┘
```

### Deployment Pipeline

```
┌─────┐   ┌───────┐   ┌──────┐   ┌─────────┐   ┌─────────┐   ┌──────┐
│Code │──▶│ Build │──▶│ Test │──▶│ Scan    │──▶│ Deploy  │──▶│ Prod │
│Push │   │       │   │      │   │         │   │ Staging │   │      │
└─────┘   └───────┘   └──────┘   └─────────┘   └─────────┘   └──────┘
             │           │           │             │            │
           Docker     xUnit      SonarQube      E2E Tests   Blue/Green
           Build      Jasmine    Snyk           Load Tests  Canary
           Push       Cypress    Trivy
           to ECR
```

---

## Technology Decisions

See [docs/architecture/adr/](docs/architecture/adr/) for detailed Architecture Decision Records.

| Decision                | Choice         | Rationale                                    |
| ----------------------- | -------------- | -------------------------------------------- |
| Container Orchestration | ECS Fargate    | Serverless containers, no cluster management |
| API Framework           | ASP.NET Core 8 | Performance, C# ecosystem, mature            |
| Frontend Framework      | Angular 17     | Enterprise-ready, TypeScript, NgRx           |
| IaC Tool                | Terraform      | Multi-cloud capable, large community         |
| Messaging               | MSK + SNS/SQS  | MSK for streams, SNS/SQS for pub/sub         |
| AI/ML                   | AWS Native     | Textract, Comprehend, Bedrock integration    |

---

## Next Steps

1. Review [docs/architecture/](docs/architecture/) for detailed diagrams
2. See [docs/api-specs/](docs/api-specs/) for API contracts
3. Follow [docs/runbooks/](docs/runbooks/) for deployment procedures

---

*Last Updated: 2026-01-29*
