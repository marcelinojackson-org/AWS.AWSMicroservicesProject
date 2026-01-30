# 📘 Deployment Runbooks

Step-by-step procedures for deploying and operating the AWS Microservices Project platform.

## Runbook Index

| #   | Document                          | Description                            |
| --- | --------------------------------- | -------------------------------------- |
| 00  | `00-prerequisites.md`             | Required tools and access              |
| 01  | `01-aws-account-setup.md`         | Initial AWS account configuration      |
| 02  | `02-infrastructure-deployment.md` | Terraform apply procedures             |
| 03  | `03-database-setup.md`            | Database initialization and migrations |
| 04  | `04-application-deployment.md`    | ECS service deployment                 |
| 05  | `05-monitoring-setup.md`          | CloudWatch dashboards and alarms       |
| 06  | `06-troubleshooting.md`           | Common issues and solutions            |
| 07  | `07-disaster-recovery.md`         | Backup and recovery procedures         |

## Runbook Format

Each runbook follows this structure:

1. **Prerequisites** - What you need before starting
2. **Steps** - Numbered steps with exact commands
3. **Verification** - How to confirm success
4. **Rollback** - How to undo if needed
5. **Troubleshooting** - Common issues

## Execution

Runbooks should be executed in order (00 → 07) for initial setup.

For updates, execute only the relevant runbook.
