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

output "pipeline_role_arn" {
  value = module.iam_oidc.role_arn
}

output "codestar_connection_arn" {
  value = module.codepipeline.connection_arn
}