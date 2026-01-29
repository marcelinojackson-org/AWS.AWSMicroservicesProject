# Compliance & Tax API

Microservice for compliance checking and tax calculations.

## Responsibilities

- Execute compliance rules
- Calculate tax liabilities
- Track compliance status
- Generate compliance reports
- Maintain audit trail

## API Endpoints

| Method | Endpoint                    | Description               |
| ------ | --------------------------- | ------------------------- |
| POST   | `/api/compliance/check`     | Initiate compliance check |
| GET    | `/api/compliance/{id}`      | Get check results         |
| GET    | `/api/compliance/rules`     | List active rules         |
| POST   | `/api/tax/calculate`        | Calculate tax liability   |
| GET    | `/api/tax/history/{caseId}` | Tax calculation history   |

## Database

- **Aurora PostgreSQL** - Tax calculations (precision math)
- **DynamoDB** - Compliance rules (fast lookup)

## Running Locally

```bash
dotnet run --project ComplianceTax.API.csproj
# API available at https://localhost:5003
```
