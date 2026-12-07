terraform {
  required_version = ">= 1.9.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket       = "alif-tfstate-292743064473"
    key          = "prod/terraform.tfstate"
    region       = "ap-southeast-2"
    use_lockfile = true
    encrypt      = true
  }
}

provider "aws" {
  region              = var.aws_region
  allowed_account_ids = [var.account_id]

  default_tags {
    tags = {
      Project     = var.project
      Environment = var.environment
      ManagedBy   = "terraform"
    }
  }
}

module "networking" {
  source = "./modules/networking"

  project              = var.project
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "kubevpc" {
  source = "./modules/kubevpc"

  name         = "${var.project}-${var.environment}-kubevpc"
  cluster_name = var.eks_cluster_name
  vpc_cidr     = var.kubevpc_cidr
}

module "eks" {
  source = "./modules/eks"

  cluster_name        = var.eks_cluster_name
  kubernetes_version  = var.eks_kubernetes_version
  private_subnet_ids  = module.kubevpc.private_subnet_ids
  public_subnet_ids   = module.kubevpc.public_subnet_ids
  public_access_cidrs = var.eks_public_access_cidrs
  node_count          = var.eks_node_count
}

module "database" {
  source = "./modules/database"

  project               = var.project
  environment           = var.environment
  vpc_id                = module.networking.vpc_id
  private_subnet_ids    = module.networking.private_subnet_ids
  db_name               = var.db_name
  db_username           = var.db_username
  instance_class        = var.db_instance_class
  allocated_storage     = var.db_allocated_storage
  engine_version        = var.db_engine_version
  backup_retention_days = var.db_backup_retention_days
}

module "backend" {
  source = "./modules/backend"

  project              = var.project
  environment          = var.environment
  vpc_id               = module.networking.vpc_id
  public_subnet_ids    = module.networking.public_subnet_ids
  private_subnet_ids   = module.networking.private_subnet_ids
  db_security_group_id = module.database.security_group_id
  db_secret_arn        = module.database.secret_arn
  instance_type        = var.instance_type
  app_port             = var.app_port
  health_check_path    = var.health_check_path
}

module "frontend" {
  source = "./modules/frontend"

  project      = var.project
  environment  = var.environment
  account_id   = var.account_id
  alb_dns_name = module.backend.alb_dns_name
  price_class  = var.price_class
}

module "codepipeline" {
  source = "./modules/codepipeline"

  project           = var.project
  environment       = var.environment
  account_id        = var.account_id
  admin_policy_arn  = var.pipeline_policy_arn
  source_repository = var.pipeline_source_repository
  source_branch     = var.pipeline_source_branch
  terraform_dir     = var.pipeline_terraform_dir
  terraform_version = var.terraform_version
  approval_email    = var.approval_email
}