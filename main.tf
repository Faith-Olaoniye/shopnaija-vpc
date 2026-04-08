# ShopNaija VPC Infrastructure
# Terraform Module: terraform-aws-modules/vpc/aws
# Region: eu-west-1 (Ireland)

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  required_version = ">= 1.3.0"
}

provider "aws" {
  region = "eu-west-1"
}

locals {
  vpc_name = "shopnaija-vpc"
  vpc_cidr = "10.0.0.0/16"

  azs = ["eu-west-1a", "eu-west-1b"]

  public_subnets      = ["10.0.1.0/24", "10.0.2.0/24"]
  private_app_subnets = ["10.0.10.0/24", "10.0.20.0/24"]
  private_db_subnets  = ["10.0.100.0/24", "10.0.200.0/24"]
}

module "shopnaija_vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  name = local.vpc_name
  cidr = local.vpc_cidr
  azs  = local.azs 

  public_subnets  = local.public_subnets
  private_subnets = concat(local.private_app_subnets, local.private_db_subnets)

  enable_nat_gateway     = true
  single_nat_gateway     = true
  one_nat_gateway_per_az = false

  enable_dns_hostnames    = true
  enable_dns_support      = true
  map_public_ip_on_launch = true

  tags = {
    Project     = "ShopNaija"
    Environment = "production"
    ManagedBy   = "Terraform"
    Owner       = "DevOps"
  }

  public_subnet_tags = {
    Tier = "Public"
    Role = "LoadBalancer-Bastion"
  }

  private_subnet_tags = {
    Tier = "Private"
  }
}