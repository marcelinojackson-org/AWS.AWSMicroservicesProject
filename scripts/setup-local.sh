#!/bin/bash
# ============================================
# AWS Microservices Project - Local Development Setup
# ============================================

set -e

echo "🏛️ AWS Microservices Project - Local Development Setup"
echo "=========================================="

# Check prerequisites
echo ""
echo "📋 Checking prerequisites..."

check_command() {
    if command -v $1 &> /dev/null; then
        echo "  ✅ $1 found: $($1 --version 2>&1 | head -n 1)"
    else
        echo "  ❌ $1 not found - please install it"
        exit 1
    fi
}

check_command dotnet
check_command node
check_command npm
check_command docker
check_command terraform
check_command aws

# Install .NET tools
echo ""
echo "📦 Installing .NET tools..."
dotnet tool restore || true

# Restore NuGet packages
echo ""
echo "📦 Restoring .NET packages..."
cd src/backend
dotnet restore
cd ../..

# Install npm packages
echo ""
echo "📦 Installing npm packages..."
if [ -f "src/frontend/aws-microservices-project-portal/package.json" ]; then
    cd src/frontend/aws-microservices-project-portal
    npm install
    cd ../../..
else
    echo "  ⚠️ Angular project not yet initialized"
fi

# Start Docker services
echo ""
echo "🐳 Starting Docker services..."
if [ -f "docker-compose.yml" ]; then
    docker-compose up -d
else
    echo "  ⚠️ docker-compose.yml not yet created"
fi

echo ""
echo "✅ Local setup complete!"
echo ""
echo "Next steps:"
echo "  1. Start backend: cd src/backend && dotnet run --project services/CaseManagement.API"
echo "  2. Start frontend: cd src/frontend/aws-microservices-project-portal && npm start"
echo "  3. Open: http://localhost:4200"
