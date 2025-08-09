# ETL Project (Airflow + Spark + MySQL + MinIO + Terraform)

## Overview
This project is a runnable local/dev skeleton and Terraform dev infra to bootstrap:
- Local stack (docker-compose): MySQL, Airflow, Spark
- MinIO used in examples (not included in minimal compose; can be added)
- Terraform dev modules: s3, rds, ecr (dev-friendly)
- GitHub Actions workflows (CI/CD + Terraform)

## How to run locally (quick)
1. Install Docker & Docker Compose.
2. From project root:
   ```
   docker-compose up -d
   ```
3. Access Airflow UI: http://localhost:8080
   Access Adminer: http://localhost:8081

## Terraform (dev)
- Terraform files are in `terraform/envs/dev/`
- Ensure you have an S3 bucket + DynamoDB table for backend or run backend/bootstrap manually.
- Set `TF_VAR_db_password` env var or pass when applying.

## Notes
- Replace placeholders (ECR URLs, AWS account info, secrets) before running CI workflows.
- This repo is a starting point — production deployment requires VPC, security groups, private RDS, IAM roles, etc.
# etl-project
