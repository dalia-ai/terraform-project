output "launch_template_id" {
  description = "Identifiant du Launch Template"
  value       = aws_launch_template.app.id
}

output "autoscaling_group_name" {
  description = "Nom de l'Auto Scaling Group"
  value       = aws_autoscaling_group.app.name
}

output "ami_id" {
  description = "AMI Amazon Linux"
  value       = nonsensitive(data.aws_ssm_parameter.amazon_linux.value)
}
