output "alb_security_group_id" {
  description = "Identifiant du Security Group ALB"
  value       = aws_security_group.alb.id
}

output "app_security_group_id" {
  description = "Identifiant du Security Group applicatif"
  value       = aws_security_group.app.id
}

output "db_security_group_id" {
  description = "Identifiant du Security Group RDS"
  value       = aws_security_group.db.id
}