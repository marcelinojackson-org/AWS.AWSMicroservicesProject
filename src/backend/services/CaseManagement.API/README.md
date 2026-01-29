# Case Management API

Microservice for immigration case lifecycle management.

## Responsibilities

- Create, read, update immigration cases
- Manage case status transitions
- Assign cases to officers
- Track applicant information
- Maintain case notes and timeline

## API Endpoints

| Method | Endpoint                   | Description            |
| ------ | -------------------------- | ---------------------- |
| GET    | `/api/cases`               | List cases (paginated) |
| POST   | `/api/cases`               | Create new case        |
| GET    | `/api/cases/{id}`          | Get case details       |
| PUT    | `/api/cases/{id}`          | Update case            |
| PATCH  | `/api/cases/{id}/status`   | Transition status      |
| POST   | `/api/cases/{id}/notes`    | Add case note          |
| GET    | `/api/cases/{id}/timeline` | Get case history       |

## Database

- **Aurora PostgreSQL** for relational data
- Tables: Cases, Applicants, CaseNotes, Assignments

## Running Locally

```bash
dotnet run --project CaseManagement.API.csproj
# API available at https://localhost:5001
```
