<img width="1549" height="751" alt="image" src="https://github.com/user-attachments/assets/0b30d5ae-ecae-497f-9f53-42be71d1d243" />


# Terraform Multi-Environment Infrastructure (Dev, Staging, Prod)

This project provisions **AWS Infrastructure (EC2, S3, DynamoDB)** across **multiple environments (Development, Staging, Production)** using **Terraform** and a **modular approach**.

---

## 📌 Project Overview

Infrastructure as Code (IaC) is implemented using **Terraform modules**, making it easy to **reuse, manage, and scale** resources across environments.  

The following AWS resources are created:

- **EC2 Instances** 🖥️  
- **S3 Buckets** 🪣  
- **DynamoDB Tables** 📊  

Environments supported:

- **Development (dev)**  
- **Staging (stg)**  
- **Production (prd)**  

All environments can be deployed **at once or independently**.

---

## 🖼️ Architecture

![Architecture](./assets/architecture.png)

**Explanation:**
- You run Terraform from your **local system**.  
- Terraform provisions AWS resources for **Dev, Staging, and Prod** environments.  
- Each environment has its own isolated resources:
  - **Dev**: EC2, S3, DynamoDB  
  - **Staging**: EC2, S3, DynamoDB  
  - **Prod**: Multiple EC2s, S3, DynamoDB  

---

## 📂 Project Structure

terraform-modules-app/
│── modules/ # Reusable modules for infra
│ ├── ec2/ # EC2 module
│ ├── s3/ # S3 module
│ └── dynamodb/ # DynamoDB module
│
│── envs/ # Environment-specific configs
│ ├── dev/ # Development environment
│ ├── stg/ # Staging environment
│ └── prd/ # Production environment
│
│── main.tf # Root Terraform file
│── variables.tf # Input variables
│── outputs.tf # Output values
│── provider.tf # AWS provider setup
│── README.md # Documentation

---

## ⚙️ Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) v1.x  
- AWS Account  
- AWS CLI configured (`aws configure`)  

---

## 🚀 Usage

### 1. Clone the Repository
```bash
git clone https://github.com/VivekModh/terraform-modules-app.git
cd terraform-modules-app
2. Initialize Terraform
terraform init
3. Plan Infrastructure
terraform plan
4. Apply Infrastructure
terraform apply -auto-approve
This will create Dev, Staging, and Production environments in one go. 🎉
