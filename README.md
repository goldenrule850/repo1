# AWS High-Availability Web Infrastructure with Terraform

## Architecture Overview

This project demonstrates a production-ready AWS infrastructure with high availability, load balancing, and proper network segmentation.

## Quick Start

1. Create `terraform.tfvars` with your values
2. Run `terraform init`
3. Run `terraform plan`
4. Run `terraform apply`

## Infrastructure Components

- **VPC**: Custom VPC with 3 public and 3 private subnets across 3 AZs
- **Load Balancer**: Application Load Balancer with health checks
- **Web Servers**: 6 EC2 instances (3 primary + 3 backup)
- **Database**: RDS MySQL in private subnets with Multi-AZ
- **Security**: Layered security groups and IAM roles

Perfect for showcasing AWS and Terraform skills!
