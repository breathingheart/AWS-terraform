variable "name" {
  description = "Name prefix for VPC resources"
  type        = string
}

variable "cluster_name" {
  description = "EKS cluster name, used for the subnet tags EKS needs"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR. Must be 10.1.0.0/20 so it never overlaps 10.0.0.0/24."
  type        = string
  default     = "10.1.0.0/20"

  validation {
    condition     = var.vpc_cidr == "10.1.0.0/20"
    error_message = "KubeVPC must use 10.1.0.0/20 so it cannot overlap the production VPC 10.0.0.0/24."
  }
}
