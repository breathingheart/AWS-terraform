output "pipeline_name" {
  value = aws_codepipeline.main.name
}

output "connection_arn" {
  description = "Authorize this connection in the AWS console before the first run"
  value       = aws_codestarconnections_connection.github.arn
}

output "artifact_bucket" {
  value = aws_s3_bucket.artifacts.bucket
}

output "approval_topic_arn" {
  value = aws_sns_topic.approval.arn
}