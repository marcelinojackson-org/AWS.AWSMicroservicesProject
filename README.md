# AWS Microservices Project

## Overview

The AWS Microservices Project is a comprehensive system designed to manage and process various aspects of case management, compliance, and document processing. It includes multiple microservices, a frontend application, and a robust database schema.

## Architecture Diagrams

- **System Context Diagram**: Provides a high-level overview of the system and its interactions with external systems.
- **Container Diagram**: Details the containers (microservices, databases, etc.) and their interactions.
- **Component Diagram**: Breaks down the components within each container and their interactions.
- **Code Diagram**: Shows the class and function structure of the system.
- **User Interaction Sequence Diagram**: Illustrates the sequence of interactions between the user and the system.
- **Internal System Interactions Sequence Diagram**: Details the internal interactions between system components.
- **Database Schema ER Diagram**: Provides a detailed view of the database schema, including tables, relationships, and attributes.

## Setup Instructions

### Prerequisites

- Node.js and npm installed
- Docker installed
- AWS CLI installed
- Terraform installed

### Local Development Setup

1. Clone the repository:
   ```sh
   git clone https://github.com/marcelinojackson-org/AWS.AWSMicroservicesProject.git
   cd AWSMicroservicesProject
   ```
2. Install dependencies:
   ```sh
   npm install
   ```
3. Start the development server:
   ```sh
   npm run dev
   ```
4. Access the frontend application at `http://localhost:4200`.

### Deployment

1. Configure environment variables in `.env` files.
2. Build the Docker images:
   ```sh
   docker-compose build
   ```
3. Deploy to AWS using Terraform:
   ```sh
   cd infrastructure/terraform
   terraform init
   terraform apply
   ```

## Contributing

Contributions are welcome! Please read the [CONTRIBUTING.md](CONTRIBUTING.md) for details on our code of conduct and the process for submitting pull requests.

## Documentation

For more detailed documentation, refer to the [docs](docs) directory.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
