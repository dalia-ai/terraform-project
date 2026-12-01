output "alb_arn" {
  description = "ARN du Load Balancer"
  value       = aws_lb.main.arn
}

output "alb_dns_name" {
  description = "Nom DNS du Load Balancer"
  value       = aws_lb.main.dns_name
}

output "alb_url" {
  description = "URL publique de l'application"
  value       = "http://${aws_lb.main.dns_name}"
}

output "target_group_arn" {
  description = "ARN du Target Group"
  value       = aws_lb_target_group.app.arn
}

output "listener_arn" {
  description = "ARN du Listener HTTP"
  value       = aws_lb_listener.http.arn
}