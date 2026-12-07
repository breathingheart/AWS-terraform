output "site_url" {
  value = "https://${module.frontend.cloudfront_domain_name}"
}

output "site_bucket_name" {
  value = module.frontend.bucket_name
}

output "cloudfront_distribution_id" {
  value = module.frontend.distribution_id
}

output "alb_dns_name" {
  value = module.backend.alb_dns_name
}

output "db_endpoint" {
  value = module.database.endpoint
}

output "db_secret_name" {
  value = module.database.secret_name
}

output "codestar_connection_arn" {
  value = module.codepipeline.connection_arn
}

output "kubevpc_vpc_id" {
  value = module.kubevpc.vpc_id
}

output "kubevpc_private_subnet_ids" {
  value = module.kubevpc.private_subnet_ids
}

output "kubevpc_public_subnet_ids" {
  value = module.kubevpc.public_subnet_ids
}

output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "eks_endpoint" {
  value = module.eks.cluster_endpoint
}
