# AWSMicroservicesProject.Lambdas

AWS Lambda functions for serverless processing.

## Functions

| Function                | Trigger     | Purpose                    |
| ----------------------- | ----------- | -------------------------- |
| `DocumentProcessor`     | S3 Upload   | Process uploaded documents |
| `NotificationHandler`   | SNS Message | Send notifications         |
| `ComplianceRulesEngine` | SQS Message | Execute compliance rules   |
| `GenAIAssistant`        | API Gateway | Immigration chatbot        |

## Deployment

Functions are deployed via:
- Terraform (infrastructure)
- GitHub Actions (code deployment)

## Local Development

```bash
# Install Lambda tools
dotnet tool install -g Amazon.Lambda.Tools

# Run locally with SAM
sam local invoke DocumentProcessor -e events/s3-upload.json
```
