# Modular Multi-Environment AWS Infrastructure with Terraform

A reusable, modular Infrastructure-as-Code (IaC) project built with **Terraform** to provision and manage AWS EC2 instances, security groups, key pairs, and S3 buckets across **Development (`dev`)**, **Staging (`stg`)**, and **Production (`prod`)** environments.

---

## Project Architecture & Structure

This repository follows the Terraform root-and-child module pattern to keep infrastructure DRY (Don't Repeat Yourself) and maintainable:

```text
.
├── main.tf                 # Root module instantiating dev, stg, and prod environments
├── provider.tf             # AWS provider configuration
├── terraform.tf            # Terraform version and required_providers block
├── output.tf               # Root outputs exposing EC2 public IPs per environment
├── .terraform.lock.hcl     # Provider dependency lock file
├── .gitignore              # Excludes local state files, .terraform/, and private SSH keys
└── infra-app/              # Reusable child module
    ├── ec2.tf              # EC2 instances, Key Pair, Default VPC, and Security Group
    ├── s3.tf               # Environment-isolated S3 bucket resources
    ├── variable.tf         # Input variables for the child module
    └── output.tf           # Child module outputs (instance public IPs)

Key Features
Reusable Child Module (./infra-app): Single source of truth for provisioning compute (EC2), networking/security groups, key pairs, and storage (S3) across environments.

Multi-Environment Isolation: Dedicated configurations for dev, stg, and prod with environment-prefixed naming (${var.env}-infra-app-server, ${var.env}-infra-app-sg, and ${var.env}-terra-key-ec2).

Conditional Storage Sizing: Dynamically configures gp3 EBS root volume sizes based on the environment (10 GB for production, 8 GB for non-production environments).

Automated Security Group Rules: Configures inbound SSH (22) and HTTP (80) access with unrestricted outbound traffic attached to the default VPC.

Security Best Practices: Sensitive files (*.tfstate, *.tfvars, and private SSH keys) are strictly excluded via .gitignore.

Prerequisites
Terraform (>= 1.5.0)

AWS CLI configured with valid IAM credentials (aws configure)

An SSH key pair (terra-key-ec2 / terra-key-ec2.pub) in the root directory


Usage

Clone the repository:

git clone [https://github.com/kevaldevganiya2005/terraform-aws-modular-infra.git](https://github.com/kevaldevganiya2005/terraform-aws-modular-infra.git)
cd terraform-aws-modular-infra

Generate an SSH key pair (required before applying):
ssh-keygen -t rsa -b 4096 -f terra-key-ec2 -N ""

Initialize Terraform:
terraform init

Validate and preview the execution plan:
terraform validate
terraform plan

Deploy the infrastructure:
terraform apply -auto-approve

View provisioned EC2 Public IPs:
terraform output

Clean up all AWS resources:
terraform destroy -auto-approve


