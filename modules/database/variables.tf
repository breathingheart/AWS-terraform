variable "project" {
  type = string
}

variable "environment" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "db_name" {
  type = string
}

variable "db_username" {
  type = string
}

variable "instance_class" {
  type = string
}

variable "allocated_storage" {
  type = number
}

variable "engine_version" {
  type = string
}

variable "backup_retention_days" {
  type = number

  validation {
    condition     = var.backup_retention_days >= 0 && var.backup_retention_days <= 1
    error_message = "backup_retention_days must be between 0 and 1 for the AWS free tier."
  }
}