aws_region  = "ap-southeast-2"
account_id  = "292743064473"
project     = "alif"
environment = "prod"

eks_cluster_name = "alif-prod-eks"
kubevpc_cidr     = "10.1.0.0/20"

eks_kubernetes_version  = "1.37"
eks_public_access_cidrs = ["150.129.159.223/32"]
eks_node_count          = 0

vpc_cidr             = "10.0.0.0/24"
availability_zones   = ["ap-southeast-2a", "ap-southeast-2b"]
public_subnet_cidrs  = ["10.0.0.0/26", "10.0.0.64/26"]
private_subnet_cidrs = ["10.0.0.128/26", "10.0.0.192/26"]

instance_type     = "t3.small"
app_port          = 3000
health_check_path = "/api/health"

db_name                  = "alif"
db_username              = "alif_admin"
db_instance_class        = "db.t4g.micro"
db_allocated_storage     = 20
db_engine_version        = "16"
db_backup_retention_days = 1

price_class = "PriceClass_200"

github_repo = "breathingheart/alif"

# Broad access for now so the first pipeline runs succeed. Narrow this to a
# custom policy for the resources above before relying on it long term.
pipeline_policy_arn = "arn:aws:iam::292743064473:policy/alif-prod-pipeline-deploy"

pipeline_source_repository = "breathingheart/AWS-terraform"
pipeline_source_branch     = "main"
pipeline_terraform_dir     = "."
terraform_version          = "1.17.2"
approval_email             = "breathingheart01@gmail.com"