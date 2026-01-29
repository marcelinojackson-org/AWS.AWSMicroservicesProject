# 🏛️ Beacon Hill Immigration Platform

[![.NET](https://img.shields.io/badge/.NET-8.0-512BD4?logo=dotnet)](https://dotnet.microsoft.com/)
[![Angular](https://img.shields.io/badge/Angular-17+-DD0031?logo=angular)](https://angular.io/)
[![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?logo=amazonaws)](https://aws.amazon.com/)
[![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform)](https://www.terraform.io/)
[![License](https://img.shields.io/badge/License-Proprietary-red)]()

> **Enterprise-grade Immigration Case Management Platform** built on AWS with microservices architecture, AI-powered document processing, and comprehensive compliance tracking.

---

## 📋 Table of Contents

- [Overview](#overview)
- [Architecture](#architecture)
- [Technology Stack](#technology-stack)
- [Microservices](#microservices)
- [Getting Started](#getting-started)
- [Project Structure](#project-structure)
- [Documentation](#documentation)
- [Contributing](#contributing)

---

## Overview

Beacon Hill is a cloud-native immigration management system designed to streamline the immigration case lifecycle, automate document processing using AI/ML, and ensure compliance with tax and immigration regulations.

### Key Features

- 📁 **Case Management** - Complete lifecycle management for H-1B, L-1, EB-5, and other visa types
- 📄 **AI Document Processing** - Automated classification, OCR, and entity extraction
- ✅ **Compliance Engine** - Rule-based compliance checking and tax calculations
- 🤖 **GenAI Assistant** - Intelligent chatbot for immigration guidance
- 📊 **Real-time Analytics** - Dashboards and reporting capabilities
- 🔒 **Enterprise Security** - SOC 2 compliant with encryption at rest and in transit

---

## Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                        Beacon Hill Platform                         │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  ┌──────────────┐     ┌──────────────────────────────────────────┐ │
│  │   Angular    │────▶│           AWS API Gateway                │ │
│  │   Frontend   │     └──────────────┬───────────────────────────┘ │
│  └──────────────┘                    │                             │
│                                      ▼                             │
│  ┌───────────────────────────────────────────────────────────────┐ │
│  │                    Amazon ECS (Fargate)                       │ │
│  │  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────────┐│ │
│  │  │    Case     │  │  Document   │  │     Compliance &        ││ │
│  │  │ Management  │  │ Processing  │  │         Tax             ││ │
│  │  │    API      │  │    API      │  │         API             ││ │
│  │  └──────┬──────┘  └──────┬──────┘  └───────────┬─────────────┘│ │
│  └─────────┼────────────────┼─────────────────────┼──────────────┘ │
│            │                │                     │                │
│            ▼                ▼                     ▼                │
│  ┌─────────────────┐ ┌─────────────┐  ┌─────────────────────────┐ │
│  │ Aurora          │ │  DynamoDB   │  │  Aurora PostgreSQL      │ │
│  │ PostgreSQL      │ │  + S3       │  │  + DynamoDB             │ │
│  └─────────────────┘ └─────────────┘  └─────────────────────────┘ │
│                                                                     │
│  ┌───────────────────────────────────────────────────────────────┐ │
│  │                      AI/ML Services                            │ │
│  │   Textract │ Comprehend │ Bedrock │ SageMaker │ Step Functions │ │
│  └───────────────────────────────────────────────────────────────┘ │
│                                                                     │
│  ┌───────────────────────────────────────────────────────────────┐ │
│  │                    Messaging & Events                          │ │
│  │         Amazon MSK │ SNS │ SQS │ EventBridge                  │ │
│  └───────────────────────────────────────────────────────────────┘ │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

See [ARCHITECTURE.md](ARCHITECTURE.md) for detailed architecture documentation.

---

## Technology Stack

### Backend
| Technology            | Version | Purpose                     |
| --------------------- | ------- | --------------------------- |
| .NET Core             | 8.0     | Microservices runtime       |
| C#                    | 12      | Primary language            |
| Entity Framework Core | 8.0     | ORM for PostgreSQL          |
| MediatR               | 12.x    | CQRS pattern implementation |
| FluentValidation      | 11.x    | Request validation          |
| xUnit                 | 2.x     | Unit testing                |

### Frontend
| Technology       | Version | Purpose              |
| ---------------- | ------- | -------------------- |
| Angular          | 17+     | SPA framework        |
| TypeScript       | 5.x     | Type-safe JavaScript |
| NgRx             | 17.x    | State management     |
| Angular Material | 17.x    | UI component library |
| RxJS             | 7.x     | Reactive programming |
| Jasmine/Karma    | Latest  | Unit testing         |
| Cypress          | 13.x    | E2E testing          |

### AWS Services
| Service               | Purpose                 |
| --------------------- | ----------------------- |
| **API Gateway**       | REST API management     |
| **ECS Fargate**       | Container orchestration |
| **Lambda**            | Serverless functions    |
| **Aurora PostgreSQL** | Relational database     |
| **DynamoDB**          | NoSQL database          |
| **S3**                | Object storage          |
| **MSK (Kafka)**       | Event streaming         |
| **SNS/SQS**           | Pub/Sub messaging       |
| **Step Functions**    | Workflow orchestration  |
| **Textract**          | Document OCR            |
| **Comprehend**        | NLP/NER                 |
| **Bedrock**           | GenAI (Claude)          |
| **SageMaker**         | ML model hosting        |
| **CloudWatch**        | Monitoring & logging    |
| **X-Ray**             | Distributed tracing     |

### DevOps
| Tool           | Purpose                |
| -------------- | ---------------------- |
| GitHub Actions | CI/CD pipelines        |
| Terraform      | Infrastructure as Code |
| Docker         | Containerization       |
| SonarQube      | Code quality           |
| Snyk           | Security scanning      |
| Trivy          | Container scanning     |

---

## Microservices

### 1. Case Management API
Manages the complete immigration case lifecycle.

| Endpoint                 | Method | Description            |
| ------------------------ | ------ | ---------------------- |
| `/api/cases`             | GET    | List cases (paginated) |
| `/api/cases`             | POST   | Create new case        |
| `/api/cases/{id}`        | GET    | Get case details       |
| `/api/cases/{id}`        | PUT    | Update case            |
| `/api/cases/{id}/status` | PATCH  | Transition case status |

### 2. Document Processing API
Handles document uploads and AI-powered processing.

| Endpoint                        | Method | Description           |
| ------------------------------- | ------ | --------------------- |
| `/api/documents/upload`         | POST   | Upload document       |
| `/api/documents/{id}`           | GET    | Get document metadata |
| `/api/documents/{id}/process`   | POST   | Trigger AI processing |
| `/api/documents/{id}/extracted` | GET    | Get extracted data    |

### 3. Compliance & Tax API
Manages compliance checks and tax calculations.

| Endpoint                    | Method | Description               |
| --------------------------- | ------ | ------------------------- |
| `/api/compliance/check`     | POST   | Initiate compliance check |
| `/api/compliance/{id}`      | GET    | Get check results         |
| `/api/tax/calculate`        | POST   | Calculate tax liability   |
| `/api/tax/history/{caseId}` | GET    | Tax calculation history   |

---

## Getting Started

### Prerequisites

```bash
# Required tools
- .NET SDK 8.0+
- Node.js 20+
- Docker 24+
- Terraform 1.5+
- AWS CLI v2
```

### Quick Start

```bash
# Clone the repository
git clone https://github.com/marcelino-jackson/BeaconHillProject.git
cd BeaconHillProject

# Install dependencies
./scripts/setup-local.sh

# Start local development
docker-compose up -d

# Run backend services
cd src/backend
dotnet run --project services/CaseManagement.API

# Run frontend
cd src/frontend/beacon-hill-portal
npm install
npm start
```

### AWS Deployment

See the [Deployment Runbook](docs/runbooks/02-infrastructure-deployment.md) for detailed AWS deployment instructions.

```bash
# Deploy infrastructure
cd infrastructure/terraform/environments/dev
terraform init
terraform plan
terraform apply

# Deploy applications
./scripts/deploy-aws.sh dev
```

---

## Project Structure

```
BeaconHillProject/
├── docs/                           # Documentation
│   ├── architecture/               # Architecture diagrams
│   ├── api-specs/                  # OpenAPI specifications
│   └── runbooks/                   # Deployment runbooks
│
├── src/                            # Source code
│   ├── frontend/                   # Angular application
│   │   └── beacon-hill-portal/
│   └── backend/                    # .NET microservices
│       ├── services/               # API services
│       ├── shared/                 # Shared libraries
│       └── functions/              # Lambda functions
│
├── infrastructure/                 # Infrastructure as Code
│   ├── terraform/                  # Terraform modules
│   └── cloudformation/             # CloudFormation templates
│
├── devops/                         # CI/CD and Docker
│   ├── github-actions/             # GitHub Actions workflows
│   ├── docker/                     # Dockerfiles
│   └── kubernetes/                 # K8s manifests
│
├── ai-ml/                          # AI/ML components
│   ├── document-classification/
│   ├── named-entity-recognition/
│   └── genai-assistant/
│
├── tests/                          # Test suites
│   ├── unit/
│   ├── integration/
│   ├── e2e/
│   └── load/
│
└── scripts/                        # Utility scripts
```

---

## Documentation

| Document                                 | Description                      |
| ---------------------------------------- | -------------------------------- |
| [ARCHITECTURE.md](ARCHITECTURE.md)       | High-level architecture overview |
| [MASTER_PLAN.md](MASTER_PLAN.md)         | Project execution plan           |
| [CONTRIBUTING.md](CONTRIBUTING.md)       | Development guidelines           |
| [docs/architecture/](docs/architecture/) | Detailed architecture diagrams   |
| [docs/api-specs/](docs/api-specs/)       | OpenAPI specifications           |
| [docs/runbooks/](docs/runbooks/)         | Deployment procedures            |

---

## Contributing

Please read [CONTRIBUTING.md](CONTRIBUTING.md) for details on our code of conduct and the process for submitting pull requests.

---

## License

This project is proprietary and confidential. Unauthorized copying, distribution, or use is strictly prohibited.

---

## Contact

For questions or support, please contact the development team.

---

*Built with ❤️ using .NET Core, Angular, and AWS*
