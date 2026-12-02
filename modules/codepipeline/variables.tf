variable "project" {
  type = string
}

variable "environment" {
  type = string
}

variable "account_id" {
  type = string
}

variable "admin_policy_arn" {
  type = string
}

variable "source_repository" {
  description = "GitHub repository in owner/name form that holds the Terraform code"
  type        = string
}

variable "source_branch" {
  type = string
}

variable "terraform_dir" {
  description = "Folder inside the repository that holds the root Terraform code. Use . if the code is at the repository root."
  type        = string
}

variable "terraform_version" {
  type = string
}

variable "approval_email" {
  description = "Email that receives approval requests. Leave empty to skip email."
  type        = string
  default     = ""
}