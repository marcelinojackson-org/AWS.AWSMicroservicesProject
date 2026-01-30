#!/bin/bash
# ============================================
# AWS Microservices Project - Verify Local Setup
# ============================================

echo "🏛️ AWS Microservices Project - Setup Verification"
echo "===================================="
echo ""

ISSUES=0

check_command() {
    if command -v $1 &> /dev/null; then
        echo "✅ $1: $($1 --version 2>&1 | head -n 1)"
    else
        echo "❌ $1: NOT FOUND"
        ISSUES=$((ISSUES+1))
    fi
}

check_file() {
    if [ -f "$1" ]; then
        echo "✅ $1 exists"
    else
        echo "❌ $1 missing"
        ISSUES=$((ISSUES+1))
    fi
}

check_dir() {
    if [ -d "$1" ]; then
        echo "✅ $1/ exists"
    else
        echo "❌ $1/ missing"
        ISSUES=$((ISSUES+1))
    fi
}

echo "📋 Checking required tools:"
check_command dotnet
check_command node
check_command npm
check_command docker
check_command terraform
check_command aws
check_command git

echo ""
echo "📁 Checking directory structure:"
check_dir "src/backend"
check_dir "src/frontend"
check_dir "infrastructure/terraform"
check_dir "devops"
check_dir "docs"
check_dir "tests"

echo ""
echo "📄 Checking configuration files:"
check_file ".gitignore"
check_file ".editorconfig"
check_file "README.md"
check_file "ARCHITECTURE.md"
check_file "CONTRIBUTING.md"

echo ""
echo "===================================="
if [ $ISSUES -eq 0 ]; then
    echo "✅ All checks passed!"
else
    echo "⚠️ $ISSUES issue(s) found"
fi
