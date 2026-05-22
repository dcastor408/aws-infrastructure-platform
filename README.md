# AWS Three-Tier Infrastructure Platform

A production-grade AWS infrastructure built with Terraform, demonstrating
enterprise patterns including multi-AZ deployment, auto scaling, encrypted
storage, centralized monitoring, and CI/CD automation.

---

## Architecture Overview
Supporting services:
- KMS encryption for EBS, RDS, and S3
- S3 buckets with lifecycle policies for assets, logs, and backups
- CloudWatch alarms for CPU, ALB errors, and RDS storage
- SNS email alerts when alarms trigger
- VPC Flow Logs for network audit trail
- GitHub Actions for automated validation and deployment

---

## Project Structure
---

## Key Design Decisions

### Multi-environment separation
Dev and prod are completely separate Terraform root modules with
independent state, sizing, and configuration.

### Reusable modules
Each module accepts variables and exposes outputs. The same networking
module powers both dev (2 AZs) and prod (3 AZs).

### Security by default
- All EBS and RDS storage encrypted with customer-managed KMS keys
- EC2 instances enforce IMDSv2 to prevent SSRF attacks
- EC2 instances in private subnets, only reachable through the ALB
- All S3 buckets block public access
- IAM roles follow least-privilege principle
- VPC flow logs capture all network traffic

### Environment-aware configuration
Resources like RDS automatically enable Multi-AZ and deletion
protection in prod using Terraform conditionals.

### Observability
CloudWatch alarms cover CPU scaling, ALB 5XX errors, RDS CPU,
and RDS storage with a unified dashboard.

---

## Prerequisites

- Terraform 1.3 or higher
- AWS CLI 2.0 or higher
- AWS account with admin IAM access
- EC2 key pair created in your target region

---

## Deploying the Dev Environment

1. Clone the repository:
   git clone https://github.com/dcastor408/aws-infrastructure-platform.git
   cd aws-infrastructure-platform

2. Configure AWS credentials:
   aws configure

3. Set up your variables:
   cd environments/dev
   cp terraform.tfvars.example terraform.tfvars
   Edit terraform.tfvars with your values

4. Initialize Terraform:
   terraform init

5. Preview the plan:
   terraform plan

6. Deploy:
   terraform apply

7. Get your load balancer URL:
   terraform output alb_dns_name

---

## CI/CD Pipeline

The GitHub Actions workflow runs on every pull request and push to main.
Add these secrets under Settings > Secrets and variables > Actions:

  AWS_ACCESS_KEY_ID
  AWS_SECRET_ACCESS_KEY
  KEY_NAME
  DB_USERNAME
  DB_PASSWORD
  ALERT_EMAIL

---

## Cost Estimate (Dev Environment)

| Resource        | Approx Monthly Cost |
|-----------------|---------------------|
| EC2 t3.micro x1 | $8                  |
| NAT Gateway x2  | $64                 |
| RDS db.t3.micro | $13                 |
| ALB             | $16                 |
| S3 + CloudWatch | $2                  |
| Total           | ~$103               |

Destroy when not in use to minimize costs:
  cd environments/dev
  terraform destroy
