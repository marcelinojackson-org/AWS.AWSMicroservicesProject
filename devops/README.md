# 🔧 DevOps

CI/CD pipelines, Docker configurations, and Kubernetes manifests.

## Directory Structure

```
devops/
├── github-actions/          # CI/CD workflow definitions
│   ├── ci-frontend.yml      # Angular build and test
│   ├── ci-backend.yml       # .NET build and test
│   ├── ci-infrastructure.yml # Terraform validate/plan
│   ├── cd-deploy.yml        # Deployment workflow
│   └── security-scan.yml    # Security scanning
│
├── docker/                  # Dockerfiles
│   ├── Dockerfile.angular   # Angular production build
│   └── Dockerfile.dotnet    # .NET API container
│
└── kubernetes/              # K8s manifests (for EKS)
    ├── base/               # Base configurations
    └── overlays/           # Environment-specific overlays
```

## CI/CD Pipeline

```
Code Push → Build → Test → Scan → Deploy Dev → Deploy Staging → Deploy Prod
                                   (auto)        (auto)         (manual)
```

## Security Scanning

- **SAST**: SonarQube
- **DAST**: OWASP ZAP
- **SCA**: Snyk
- **Container**: Trivy
- **IaC**: Checkov
