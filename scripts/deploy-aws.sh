#!/bin/bash
# ============================================
# AWS Microservices Project - AWS Deployment Script
# ============================================

set -e

# Usage: ./deploy-aws.sh <environment>
# Example: ./deploy-aws.sh dev

ENVIRONMENT=${1:-dev}
VALID_ENVS=("dev" "staging" "prod")

echo "🏛️ AWS Microservices Project - AWS Deployment"
echo "================================"
echo "Environment: $ENVIRONMENT"
echo ""

# Validate environment
if [[ ! " ${VALID_ENVS[@]} " =~ " ${ENVIRONMENT} " ]]; then
    echo "❌ Invalid environment: $ENVIRONMENT"
    echo "   Valid options: ${VALID_ENVS[*]}"
    exit 1
fi

# Production warning
if [ "$ENVIRONMENT" == "prod" ]; then
    echo "⚠️  WARNING: You are deploying to PRODUCTION!"
    read -p "   Are you sure? (yes/no): " confirm
    if [ "$confirm" != "yes" ]; then
        echo "Deployment cancelled."
        exit 0
    fi
fi

# Check AWS credentials
echo "🔐 Checking AWS credentials..."
if ! aws sts get-caller-identity &> /dev/null; then
    echo "❌ AWS credentials not configured"
    echo "   Run: aws configure"
    exit 1
fi
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
echo "   Account: $ACCOUNT_ID"

# Deploy infrastructure
echo ""
echo "🏗️ Deploying infrastructure..."
cd infrastructure/terraform/environments/$ENVIRONMENT
terraform init
terraform plan -out=tfplan
terraform apply tfplan
cd ../../../..

# Build and push Docker images
echo ""
echo "🐳 Building and pushing Docker images..."
ECR_REGISTRY="${ACCOUNT_ID}.dkr.ecr.us-east-1.amazonaws.com"
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin $ECR_REGISTRY

# Build backend services
for service in CaseManagement DocumentProcessing ComplianceTax; do
    echo "   Building $service..."
    docker build -t aws-microservices-project-${service,,}-api:latest \
        -f devops/docker/Dockerfile.dotnet \
        --build-arg SERVICE_NAME=${service}.API \
        src/backend/
    docker tag aws-microservices-project-${service,,}-api:latest $ECR_REGISTRY/aws-microservices-project-${service,,}-api:latest
    docker push $ECR_REGISTRY/aws-microservices-project-${service,,}-api:latest
done

# Build frontend
echo "   Building frontend..."
docker build -t aws-microservices-project-portal:latest \
    -f devops/docker/Dockerfile.angular \
    src/frontend/aws-microservices-project-portal/
docker tag aws-microservices-project-portal:latest $ECR_REGISTRY/aws-microservices-project-portal:latest
docker push $ECR_REGISTRY/aws-microservices-project-portal:latest

# Update ECS services
echo ""
echo "🚀 Updating ECS services..."
aws ecs update-service --cluster aws-microservices-project-$ENVIRONMENT --service case-management-api --force-new-deployment
aws ecs update-service --cluster aws-microservices-project-$ENVIRONMENT --service document-processing-api --force-new-deployment
aws ecs update-service --cluster aws-microservices-project-$ENVIRONMENT --service compliance-tax-api --force-new-deployment

echo ""
echo "✅ Deployment complete!"
echo "   Environment: $ENVIRONMENT"
echo "   Time: $(date)"
