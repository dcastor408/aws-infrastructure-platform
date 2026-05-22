terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
  required_version = ">= 1.3.0"
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = local.common_tags
  }
}

locals {
  common_tags = {
    Project     = var.project_name
    Environment = "prod"
    ManagedBy   = "Terraform"
    Owner       = var.owner
    CostCenter  = var.cost_center
  }
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

module "security" {
  source       = "../../modules/security"
  project_name = var.project_name
  environment  = "prod"
  tags         = local.common_tags
}

module "storage" {
  source       = "../../modules/storage"
  project_name = var.project_name
  environment  = "prod"
  kms_key_arn  = module.security.kms_key_arn
  tags         = local.common_tags
}

module "networking" {
  source             = "../../modules/networking"
  project_name       = var.project_name
  environment        = "prod"
  vpc_cidr           = "10.1.0.0/16"
  availability_zones = ["${var.aws_region}a", "${var.aws_region}b", "${var.aws_region}c"]
  tags               = local.common_tags
}

module "compute" {
  source               = "../../modules/compute"
  project_name         = var.project_name
  environment          = "prod"
  vpc_id               = module.networking.vpc_id
  vpc_cidr             = module.networking.vpc_cidr
  public_subnet_ids    = module.networking.public_subnet_ids
  private_subnet_ids   = module.networking.private_subnet_ids
  ami_id               = data.aws_ami.amazon_linux.id
  instance_type        = "t3.small"
  key_name             = var.key_name
  asg_min_size         = 2
  asg_max_size         = 10
  asg_desired_capacity = 3
  logs_bucket          = module.storage.logs_bucket_name
  tags                 = local.common_tags
}

module "database" {
  source                = "../../modules/database"
  project_name          = var.project_name
  environment           = "prod"
  vpc_id                = module.networking.vpc_id
  db_subnet_group_name  = module.networking.db_subnet_group_name
  ec2_security_group_id = module.compute.ec2_security_group_id
  db_instance_class     = "db.t3.small"
  allocated_storage     = 50
  max_allocated_storage = 500
  db_name               = var.db_name
  db_username           = var.db_username
  db_password           = var.db_password
  kms_key_arn           = module.security.kms_key_arn
  tags                  = local.common_tags
}

module "monitoring" {
  source                = "../../modules/monitoring"
  project_name          = var.project_name
  environment           = "prod"
  asg_name              = module.compute.asg_name
  alb_arn_suffix        = module.compute.alb_arn
  db_instance_id        = "${var.project_name}-prod-mysql"
  scale_up_policy_arn   = module.compute.scale_up_policy_arn
  scale_down_policy_arn = module.compute.scale_down_policy_arn
  alert_email           = var.alert_email
  tags                  = local.common_tags
}
