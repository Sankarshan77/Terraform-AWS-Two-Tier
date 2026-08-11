# 🚀 Terraform AWS Two-Tier Architecture

> Infrastructure as Code (IaC) project demonstrating automated deployment of a resilient two-tier web architecture on AWS using Terraform.

---

## 📌 Project Overview

This project demonstrates how Infrastructure as Code can replace manual AWS console configuration ("ClickOps").

The complete infrastructure is defined using Terraform and can be created, modified, and destroyed using Terraform commands.

The architecture consists of:

- AWS VPC
- Public and Private Subnets
- Internet Gateway
- Public Route Table
- Web EC2 Instance
- Private Database EC2 Instance
- Web Security Group
- Database Security Group
- Terraform State Management
- Terraform Outputs

---

## 🏗️ Architecture

```text
                         INTERNET
                            │
                            ▼
                  ┌──────────────────┐
                  │ Internet Gateway │
                  └────────┬─────────┘
                           │
                           ▼
              ┌──────────────────────────┐
              │       AWS VPC            │
              │       10.0.0.0/16        │
              │                          │
              │   PUBLIC SUBNET          │
              │   10.0.1.0/24            │
              │                          │
              │   ┌──────────────────┐   │
              │   │   WEB EC2        │   │
              │   │   Apache         │   │
              │   │   Port 80        │   │
              │   └────────┬─────────┘   │
              │            │              │
              │            │ MySQL 3306   │
              │            ▼              │
              │   PRIVATE SUBNET          │
              │   10.0.2.0/24             │
              │                          │
              │   ┌──────────────────┐   │
              │   │   DATABASE EC2   │   │
              │   │   Private IP     │   │
              │   │   Port 3306      │   │
              │   └──────────────────┘   │
              │                          │
              └──────────────────────────┘