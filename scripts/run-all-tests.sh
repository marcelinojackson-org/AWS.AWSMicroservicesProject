#!/bin/bash
# ============================================
# AWS Microservices Project - Run All Tests
# ============================================

set -e

echo "🏛️ AWS Microservices Project - Test Runner"
echo "============================="
echo ""

FAILED=0

# Backend unit tests
echo "🧪 Running backend unit tests..."
cd src/backend
if dotnet test --verbosity minimal --collect:"XPlat Code Coverage"; then
    echo "   ✅ Backend tests passed"
else
    echo "   ❌ Backend tests failed"
    FAILED=1
fi
cd ../..

# Frontend unit tests
echo ""
echo "🧪 Running frontend unit tests..."
if [ -f "src/frontend/aws-microservices-project-portal/package.json" ]; then
    cd src/frontend/aws-microservices-project-portal
    if npm run test -- --watch=false --browsers=ChromeHeadless; then
        echo "   ✅ Frontend tests passed"
    else
        echo "   ❌ Frontend tests failed"
        FAILED=1
    fi
    cd ../../..
else
    echo "   ⚠️ Frontend not yet initialized, skipping"
fi

# Integration tests
echo ""
echo "🧪 Running integration tests..."
if [ -d "tests/integration" ] && [ "$(ls -A tests/integration/*.csproj 2>/dev/null)" ]; then
    cd tests/integration
    if dotnet test --verbosity minimal; then
        echo "   ✅ Integration tests passed"
    else
        echo "   ❌ Integration tests failed"
        FAILED=1
    fi
    cd ../..
else
    echo "   ⚠️ Integration tests not yet created, skipping"
fi

# E2E tests
echo ""
echo "🧪 Running E2E tests..."
if [ -f "tests/e2e/cypress.config.js" ]; then
    cd tests/e2e
    if npx cypress run; then
        echo "   ✅ E2E tests passed"
    else
        echo "   ❌ E2E tests failed"
        FAILED=1
    fi
    cd ../..
else
    echo "   ⚠️ E2E tests not yet configured, skipping"
fi

# Summary
echo ""
echo "============================="
if [ $FAILED -eq 0 ]; then
    echo "✅ All tests passed!"
    exit 0
else
    echo "❌ Some tests failed"
    exit 1
fi
