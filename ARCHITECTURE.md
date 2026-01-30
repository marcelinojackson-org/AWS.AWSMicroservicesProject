<!-- [MermaidChart: 3bd74eea-f149-487e-b620-06b0f6bc3f6c] -->
<!-- [MermaidChart: 5ce67a99-496e-46dc-8ecb-23f495664944] -->
<!-- [MermaidChart: c91deb7f-4990-4c1d-b378-c0d7e99c628f] -->
# AWS Microservices Project Architecture

## Overview

The AWS Microservices Project is a comprehensive system designed to manage and process various aspects of case management, compliance, and document processing. It is built using a microservices architecture, with each service handling specific functionalities. The system includes a frontend application, multiple backend services, and a robust database schema.

## Architecture Diagrams

- **System Context Diagram**: Provides a high-level overview of the system and its interactions with external systems. [View Diagram](docs/architecture/mmd/System-Context-Diagram.mmd)
- **Container Diagram**: Details the containers (microservices, databases, etc.) and their interactions. [View Diagram](docs/architecture/mmd/Container-Diagram.mmd)
- **Component Diagram**: Breaks down the components within each container and their interactions. [View Diagram](docs/architecture/mmd/Component-Diagram.mmd)
- **Code Diagram**: Shows the class and function structure of the system. [View Diagram](docs/architecture/mmd/Code-Diagram.mmd)
- **User Interaction Sequence Diagram**: Illustrates the sequence of interactions between the user and the system. [View Diagram](docs/architecture/mmd/User-Interaction-Sequence-Diagram.mmd)
- **Internal System Interactions Sequence Diagram**: Details the internal interactions between system components. [View Diagram](docs/architecture/mmd/Internal-System-Interactions-Sequence-Diagram.mmd)
- **Database Schema ER Diagram**: Provides a detailed view of the database schema, including tables, relationships, and attributes. [View Diagram](docs/architecture/mmd/Database-Schema-ER-Diagram.mmd)

## Components

### Frontend

- **Application**: The frontend application is built using modern web technologies such as React or Angular. It provides a user interface for interacting with the system.
- **API Gateway**: The API Gateway routes requests to the appropriate backend services and handles authentication and rate limiting.

### Backend Services

The backend is composed of 20 microservices, grouped by domain:

**Core Domain Services**
- **Auth & Identity Service**: Authentication, MFA, token issuance.
- **User & Profile Service**: User profiles, roles, preferences.
- **Case Management Service**: Case lifecycle, status, notes.
- **Case Workflow Service**: Orchestration, SLAs, approvals.
- **Task & Assignment Service**: Work queues, assignments, due dates.

**Document Services**
- **Document Intake Service**: Upload, validation, presigned URLs.
- **Document Metadata Service**: Metadata, case linkage.
- **Document Storage Service**: Storage abstraction, retention.
- **OCR & Text Extraction Service**: OCR pipeline.
- **Document Classification Service**: Document type classification.
- **Entity Extraction Service**: NER for key fields.

**Compliance & Tax Services**
- **Compliance Rules Service**: Rule definitions, versioning.
- **Compliance Check Service**: Execute checks, emit results.
- **Tax Calculation Service**: Tax computations, rules.

**Platform Services**
- **Notification Service**: Email/SMS/in-app notifications.
- **Audit & Activity Service**: Immutable audit trail.
- **Search & Index Service**: Search across cases/docs.
- **Reporting & Analytics Service**: Aggregations, exports, KPIs.
- **Integration Gateway Service**: External systems (USCIS/IRS).
- **Config & Reference Data Service**: Lookup data, system config.

### Shared Libraries

- **AWSMicroservicesProject.Common**: Contains common utility functions and models used across the system.
- **AWSMicroservicesProject.Domain**: Defines the domain models and business logic.
- **AWSMicroservicesProject.Infrastructure**: Provides infrastructure components such as database connections and logging.

### External Services

- **Email Service**: Sends email notifications using an external email service provider.
- **SMS Service**: Sends SMS notifications using Twilio.

## Database

- **Database Schema**: The database schema is designed to support the various functionalities of the system. It includes tables for users, cases, documents, and tax records.

## Deployment

- **Docker**: The system is containerized using Docker, making it easy to deploy and scale.
- **Terraform**: Infrastructure as Code (IaC) is managed using Terraform, which provisions and configures the necessary AWS resources.

## Design Decisions

- **Microservices Architecture**: The system is designed as a microservices architecture to ensure scalability, maintainability, and fault tolerance.
- **API Gateway**: An API Gateway is used to handle routing, authentication, and rate limiting, providing a single entry point for the frontend and external systems.
- **Database Design**: The database schema is normalized to reduce redundancy and improve data integrity.
- **Security**: Security is a top priority, with measures such as encryption, secure authentication, and regular security audits.

## Future Enhancements

- **CI/CD Pipeline**: Implement a continuous integration and continuous deployment (CI/CD) pipeline to automate the build, test, and deployment processes.
- **Monitoring and Logging**: Enhance monitoring and logging to provide better visibility into the system's performance and health.
- **User Authentication and Authorization**: Implement a more robust user authentication and authorization system, such as OAuth2 or OpenID Connect.

## Documentation

For more detailed documentation, refer to the [docs](docs) directory.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
