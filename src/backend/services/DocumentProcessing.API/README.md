# Document Processing API

Microservice for document upload and AI-powered processing.

## Responsibilities

- Handle document uploads (multipart)
- Store documents in S3
- Trigger AI processing pipelines
- Classify document types
- Extract entities from documents
- Provide extracted data

## API Endpoints

| Method | Endpoint                        | Description           |
| ------ | ------------------------------- | --------------------- |
| POST   | `/api/documents/upload`         | Upload document       |
| GET    | `/api/documents/{id}`           | Get document metadata |
| GET    | `/api/documents/{id}/download`  | Get signed S3 URL     |
| POST   | `/api/documents/{id}/process`   | Trigger AI processing |
| GET    | `/api/documents/{id}/extracted` | Get extracted data    |
| GET    | `/api/cases/{caseId}/documents` | List case documents   |

## AWS Integrations

- **S3** - Document storage
- **DynamoDB** - Document metadata
- **Textract** - OCR
- **Comprehend** - Entity extraction
- **Step Functions** - Processing orchestration

## Running Locally

```bash
dotnet run --project DocumentProcessing.API.csproj
# API available at https://localhost:5002
```
