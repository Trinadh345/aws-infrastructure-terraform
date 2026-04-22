# AWS Cloud Infrastructure — Terraform (IaC)

![Terraform](https://img.shields.io/badge/IaC-Terraform-7B42BC?style=flat&logo=terraform)
![AWS](https://img.shields.io/badge/Cloud-AWS-FF9900?style=flat&logo=amazonaws)
![Linux](https://img.shields.io/badge/OS-Linux-FCC624?style=flat&logo=linux)

## What This Project Does

Provisions a complete, production-ready AWS infrastructure from scratch using Terraform modules — fully automated, version-controlled, and repeatable across dev, staging, and production environments.

## Infrastructure Diagram

```
VPC (10.0.0.0/16)
├── Public Subnet  → EC2 (App Server + Docker)
├── Private Subnet → RDS (MySQL)
├── Security Groups (SSH, HTTP, DB)
├── IAM Role (EC2 least-privilege)
├── Internet Gateway
└── S3 (Terraform remote state backend)
```

## Project Structure

```
2_aws-infrastructure-terraform/
├── main.tf                    # Root module — wires everything together
├── variables.tf               # All input variables
├── outputs.tf                 # Exported values (IPs, endpoints)
├── modules/
│   ├── vpc/main.tf            # VPC, subnets, IGW, security groups
│   ├── ec2/main.tf            # EC2 instance with Docker user_data
│   ├── iam/main.tf            # IAM role & instance profile
│   └── rds/main.tf            # RDS MySQL with subnet group
└── environments/
    ├── dev/                   # Dev-specific tfvars
    ├── staging/               # Staging-specific tfvars
    └── prod/                  # Prod-specific tfvars
```

## Resources Provisioned

| AWS Service | Purpose |
|---|---|
| VPC + Subnets | Network isolation (public + private) |
| EC2 | App server with Docker pre-installed |
| IAM Role | Least-privilege access for EC2 |
| S3 | Terraform remote state backend |
| RDS MySQL | Managed database (private subnet) |
| Security Groups | Controlled inbound/outbound rules |
| Internet Gateway | Public internet access |

## Key Results

- **100% infrastructure repeatability** — no manual AWS console clicks
- **Modular structure** — each AWS service is an independent, reusable module
- **Remote state** — S3 backend prevents state conflicts across team members
- **Environment separation** — dev/staging/prod with separate tfvars

## How to Run

### Prerequisites
- Terraform >= 1.0 installed
- AWS CLI configured (`aws configure`)
- S3 bucket created for state backend

### Deploy

```bash
git clone https://github.com/Trinadh345/aws-infrastructure-terraform.git
cd aws-infrastructure-terraform

terraform init
terraform plan -var="db_password=yourpassword"
terraform apply -var="db_password=yourpassword"
```

### Deploy Specific Environment

```bash
terraform apply -var-file="environments/dev/terraform.tfvars"
```

### Destroy

```bash
terraform destroy -var="db_password=yourpassword"
```

## Connect

**Trinadh Basva** — DevOps Engineer (Fresher)
- GitHub: [github.com/Trinadh345](https://github.com/Trinadh345)
- LinkedIn: [linkedin.com/in/trinadh-basva-9015203b4](https://linkedin.com/in/trinadh-basva-9015203b4)
- Email: trinadhabasva48@gmail.com
