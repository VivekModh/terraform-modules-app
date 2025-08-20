# 🌍 Terraform Multi-Environment Infrastructure

This repository manages **AWS infrastructure** using Terraform with reusable modules.  
It provisions:
- EC2 instances
- S3 buckets
- DynamoDB tables

## 🔧 Features
- Multi-environment setup (`dev`, `prod`)
- Modular structure (EC2, S3, DynamoDB modules)
- Environment-specific variables
- State file isolation

## 🚀 Usage
```bash
cd envs/dev
terraform init
terraform apply
