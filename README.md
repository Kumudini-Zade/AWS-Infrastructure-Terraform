# AWS Infrastructure Provisioning using Terraform

A beginner-friendly Infrastructure as Code (IaC) project that provisions:
- A custom AWS VPC
- One public subnet and one private subnet
- Internet Gateway and route tables
- A public bastion EC2 instance
- A private EC2 instance intended for MySQL
- Security groups that restrict SSH and MySQL access
- An IAM instance role for AWS Systems Manager (SSM)

> **Important:** This is a starter project. It has not been deployed or verified in your AWS account. Review the configuration, understand the costs, and test it carefully before describing it as completed or deployed.

## Architecture

```text
Internet
   |
Internet Gateway
   |
Public subnet
   |
Bastion EC2 (SSH allowed only from your admin CIDR)
   |
Private subnet
   |
Private EC2 (MySQL host; no public IP)
```

The private EC2 instance has no public IP. The MySQL security group allows TCP/3306 only from the bastion security group. For a real application, prefer allowing MySQL only from the application server's security group rather than from a bastion.

## Requirements

- Terraform 1.5+
- AWS CLI
- An AWS account with permission to create VPC, EC2, IAM, and security-group resources
- AWS credentials configured locally, preferably with `aws configure` or an AWS IAM Identity Center profile

## Before you deploy

1. Review `terraform/variables.tf`.
2. Set `admin_cidr` to your own public IP in CIDR format, such as `203.0.113.10/32`. Do not use `0.0.0.0/0` for SSH.
3. Choose a region and a valid EC2 instance type for that region.
4. Check current AWS pricing. A NAT Gateway is intentionally not included, so the private instance does not automatically have internet access for package installation or updates.
5. Never upload AWS credentials, private keys, `.tfstate` files, or `.tfvars` containing secrets to GitHub.

## Deploy

From the repository root:

```bash
cd terraform
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Review the plan carefully before confirming `apply`.

## Access and MySQL setup

The bastion instance is configured with an SSH key pair that you create and manage separately. The private database instance has no public IP. This starter project does not automatically install or configure MySQL because the private subnet has no outbound internet route by default.

For a learning lab, connect to the private instance using a deliberately configured secure management path (for example, AWS Systems Manager after verifying the instance is registered and reachable). Do not expose MySQL to the public internet.

## Clean up

When finished, run:

```bash
terraform destroy
```

Review the destroy plan and confirm only resources created by this project will be removed. Check the AWS Billing console afterward.

## Suggested GitHub repository description

Terraform project that provisions a secure AWS VPC with public and private subnets, EC2 instances, IAM access for Systems Manager, and security groups for private MySQL connectivity.

## Suggested resume wording

**AWS Infrastructure Provisioning using Terraform**
- Created Terraform configuration to define an AWS VPC with public and private subnets.
- Defined EC2 instances, IAM instance access, route tables, and security groups as Infrastructure as Code.
- Restricted SSH access to a configurable administrator CIDR and kept the MySQL host in a private subnet.
- Documented deployment, validation, and cleanup steps.

Only use past-tense wording such as “deployed” or “implemented” after you have actually run and tested the project.
