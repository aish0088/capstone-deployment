output "instance_id" {
  description = "ID of the web server"
  value       = aws_instance.web.id
}

output "public_ip" {
  description = "Public IP of the web server"
  value       = aws_instance.web.public_ip
}

output "website_url" {
  description = "Open this in a browser"
  value       = "http://${aws_instance.web.public_ip}"
}

output "alerts_topic_arn" {
  description = "SNS topic for alarm emails"
  value       = aws_sns_topic.alerts.arn
}