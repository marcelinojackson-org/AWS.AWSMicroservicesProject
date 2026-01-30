# 📡 API Specifications

This directory contains OpenAPI 3.0 specifications for all AWS Microservices Project APIs.

## API Index

| API                 | Specification                          | Base Path                     |
| ------------------- | -------------------------------------- | ----------------------------- |
| Case Management     | `openapi/case-management-api.yaml`     | `/api/cases`                  |
| Document Processing | `openapi/document-processing-api.yaml` | `/api/documents`              |
| Compliance & Tax    | `openapi/compliance-tax-api.yaml`      | `/api/compliance`, `/api/tax` |

## Specification Format

All specifications follow **OpenAPI 3.0** format and include:
- Endpoint definitions
- Request/response schemas
- Authentication requirements
- Error responses

## Viewing Specifications

### Using Swagger UI

```bash
# Install swagger-ui locally
npm install -g swagger-ui-watcher

# View a specification
swagger-ui-watcher docs/api-specs/openapi/case-management-api.yaml
```

### Using VS Code

Install the "OpenAPI (Swagger) Editor" extension for:
- Syntax highlighting
- Schema validation
- Preview rendering

## API Versioning

APIs are versioned using URL path versioning: `/api/v1/cases`

Major version changes indicate breaking changes.
