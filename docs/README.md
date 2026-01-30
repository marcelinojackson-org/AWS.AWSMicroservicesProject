# 📚 AWS Microservices Project Documentation

This directory contains all project documentation organized by category.

## Directory Structure

```
docs/
├── architecture/           # Architecture diagrams and ADRs
│   ├── adr/               # Architecture Decision Records
│   └── *.md               # Mermaid diagrams (BCD, C4, Sequence, etc.)
│
├── api-specs/             # API specifications
│   └── openapi/           # OpenAPI 3.0 specifications
│
├── frontend/              # Frontend documentation
│   ├── component-library.md
│   ├── state-management.md
│   └── style-guide.md
│
├── infrastructure/        # Infrastructure documentation
│   ├── network-topology.md
│   └── security-model.md
│
├── testing/               # Testing documentation
│   ├── test-strategy.md
│   └── test-data-management.md
│
└── runbooks/              # Deployment and operations
    ├── 00-prerequisites.md
    ├── 01-aws-account-setup.md
    ├── 02-infrastructure-deployment.md
    └── ...
```

## Quick Links

- [Architecture Overview](architecture/README.md)
- [API Specifications](api-specs/README.md)
- [Deployment Runbooks](runbooks/README.md)
- [Glossary](GLOSSARY.md)

## Documentation Standards

- All diagrams use **Mermaid** syntax for version control
- Documentation follows **Markdown** format
- Keep documentation close to code (in same repo)
- Update docs as part of feature development (not after)
