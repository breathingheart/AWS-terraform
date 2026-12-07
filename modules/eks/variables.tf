variable "cluster_name" {
  type = string
}

variable "kubernetes_version" {
  description = "EKS version, taken from describe-cluster-versions"
  type        = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "handler_role_name" {
  description = "Operator role that gets cluster admin through an access entry"
  type        = string
  default     = "alif-eks-handler"
}

variable "public_access_cidrs" {
  description = "IPs allowed to reach the public Kubernetes API endpoint"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "cluster_log_types" {
  type    = list(string)
  default = ["api", "audit"]
}

variable "node_pool_name" {
  type    = string
  default = "processor-node-pool"
}

variable "node_instance_type" {
  type    = string
  default = "t3.medium"
}

variable "node_count" {
  description = "Desired size of the node pool."
  type        = number
  default     = 2
}

variable "node_min_size" {
  type    = number
  default = 0
}

variable "node_max_size" {
  type    = number
  default = 2
}

variable "addons" {
  type    = list(string)
  default = ["vpc-cni", "kube-proxy", "coredns"]
}
