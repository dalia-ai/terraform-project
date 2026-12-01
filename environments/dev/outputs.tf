output "alb_dns_name" {
  description = "Nom DNS du Load Balancer"
  value       = module.load_balancer.alb_dns_name
}

output "alb_url" {
  description = "URL publique de l'application"
  value       = module.load_balancer.alb_url
}

output "target_group_arn" {
  description = "ARN du Target Group"
  value       = module.load_balancer.target_group_arn
}
output "launch_template_id" {
  description = "Identifiant du Launch Template"
  value       = module.compute.launch_template_id
}

output "autoscaling_group_name" {
  description = "Nom de l'Auto Scaling Group"
  value       = module.compute.autoscaling_group_name
}

output "ami_id" {
  description = "AMI Amazon Linux"
  value       = module.compute.ami_id
}

output "db_endpoint" {
  description = "Endpoint de la base RDS"
  value       = module.database.db_endpoint
}

output "db_identifier" {
  description = "Identifiant de la base RDS"
  value       = module.database.db_identifier
}

output "db_name" {
  description = "Nom de la base de donnees"
  value       = module.database.db_name
}

output "storage_bucket_name" {
  description = "Nom du bucket S3 applicatif"
  value       = module.storage.bucket_name
}

output "storage_bucket_arn" {
  description = "ARN du bucket S3 applicatif"
  value       = module.storage.bucket_arn
}