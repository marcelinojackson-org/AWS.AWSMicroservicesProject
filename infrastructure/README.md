# 🏗️ Infrastructure as Code

AWS infrastructure defined using Terraform and CloudFormation.

## Directory Structure

```
infrastructure/
├── terraform/
│   ├── modules/              # Reusable modules
│   │   ├── networking/       # VPC, subnets, security groups
│   │   ├── compute/          # ECS, Lambda, Batch
│   │   ├── database/         # Aurora, DynamoDB
│   │   ├── messaging/        # MSK, SNS, SQS
│   │   ├── storage/          # S3, EFS
│   │   ├── api-gateway/      # API Gateway config
│   │   ├── ai-ml/            # SageMaker, Bedrock
│   │   ├── security/         # IAM, KMS, Secrets
│   │   ├── observability/    # CloudWatch, X-Ray
│   │   └── cdn/              # CloudFront, Route53
│   ├── environments/
│   │   ├── dev/
│   │   ├── staging/
│   │   └── prod/
│   └── backend.tf            # S3 state backend
│
└── cloudformation/           # Alternative CFN templates
```

## Quick Start

```bash
# Initialize Terraform
cd terraform/environments/dev
terraform init

# Plan changes
terraform plan -out=tfplan

# Apply changes
terraform apply tfplan

# Destroy (careful!)
terraform destroy
```

## State Management

Terraform state is stored in S3 with DynamoDB locking:
- Bucket: `aws-microservices-project-terraform-state`
- Lock table: `aws-microservices-project-terraform-locks`
