variable "aws_region" {
  type = string
}

variable "account_id" {
  type = string
}

variable "project" {
  type = string
}

variable "environment" {
  type = string
}

variable "eks_cluster_name" {
  type = string
}

variable "eks_kubernetes_version" {
  type = string
}

variable "eks_public_access_cidrs" {
  type = list(string)
}

variable "eks_node_count" {
  description = "Fixed number of EKS worker nodes"
  type        = number
  default     = 2
}

variable "kubevpc_cidr" {
  type    = string
  default = "10.1.0.0/20"
}

variable "vpc_cidr" {
  type = string
}

variable "availability_zones" {
  type = list(string)
}

variable "public_subnet_cidrs" {
  type = list(string)
}

variable "private_subnet_cidrs" {
  type = list(string)
}

variable "instance_type" {
  type = string
}

variable "app_port" {
  type = number
}

variable "health_check_path" {
  type = string
}

variable "db_name" {
  type = string
}

variable "db_username" {
  type = string
}

variable "db_instance_class" {
  type = string
}

variable "db_allocated_storage" {
  type = number
}

variable "db_engine_version" {
  type = string
}

variable "db_backup_retention_days" {
  type = number

  validation {
    condition     = var.db_backup_retention_days >= 0 && var.db_backup_retention_days <= 1
    error_message = "db_backup_retention_days must be between 0 and 1 for the AWS free tier."
  }
}

variable "price_class" {
  type = string
}

variable "github_repo" {
  type = string
}

variable "pipeline_policy_arn" {
  type = string
}

variable "pipeline_source_repository" {
  type = string
}

variable "pipeline_source_branch" {
  type = string
}

variable "pipeline_terraform_dir" {
  type = string
}

variable "terraform_version" {
  type = string
}

variable "approval_email" {
  type    = string
  default = ""
}