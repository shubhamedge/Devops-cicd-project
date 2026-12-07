# DevOps CI/CD Project

A Flask app delivered through a full CI/CD pipeline: Docker, GitHub Actions,
Terraform, Kubernetes (AKS) and monitoring.

## Quick start

make install
source .venv/bin/activate
make test
make run

## Endpoints

- GET /        greeting and hostname
- GET /health  health check
- GET /version application version
