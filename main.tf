terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {
    bucket = "trinadh-terraform-state"
    key    = "devops/terraform.tfstate"
    region = "ap-south-1"
  }
}

provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source     = "./modules/vpc"
  vpc_cidr   = var.vpc_cidr
  env        = var.environment
}

module "ec2" {
  source        = "./modules/ec2"
  subnet_id     = module.vpc.public_subnet_id
  sg_id         = module.vpc.sg_id
  instance_type = var.instance_type
  env           = var.environment
}

module "iam" {
  source = "./modules/iam"
  env    = var.environment
}

module "rds" {
  source            = "./modules/rds"
  subnet_ids        = module.vpc.private_subnet_ids
  sg_id             = module.vpc.sg_id
  db_password       = var.db_password
  env               = var.environment
}
