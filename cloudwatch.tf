variable "alert_email" {
  type    = string
  default = "breathingheart01@gmail.com"
}

# Existing log group, unchanged
resource "aws_cloudwatch_log_group" "api" {
  name              = "/${var.project}/${var.environment}/api"
  retention_in_days = 1
}

# Email alerts topic
resource "aws_sns_topic" "alerts" {
  name = "${var.project}-${var.environment}-alerts"
}

# AWS sends a confirmation email that must be clicked before alerts arrive
resource "aws_sns_topic_subscription" "alerts_email" {
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = var.alert_email
}

# One alarm per API server, so any single server going above 2% sends an email
resource "aws_cloudwatch_metric_alarm" "high_cpu" {
  for_each = toset(module.backend.instance_ids)

  alarm_name          = "High CPU on alif-prod-api nodes - ${each.value}"
  alarm_description   = "The alif-prod-api nodes are running on high ulitization"
  namespace           = "AWS/EC2"
  metric_name         = "CPUUtilization"
  dimensions          = { InstanceId = each.value }
  statistic           = "Average"
  period              = 300
  evaluation_periods  = 1
  threshold           = 2
  comparison_operator = "GreaterThanThreshold"
  treat_missing_data  = "notBreaching"
  alarm_actions       = [aws_sns_topic.alerts.arn]
}
