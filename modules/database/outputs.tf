output "db_identifier" {
  description = "Identifiant RDS"
  value       = aws_db_instance.main.identifier
}

output "db_endpoint" {
  description = "Endpoint de la base RDS"
  value       = aws_db_instance.main.endpoint
}

output "db_address" {
  description = "Adresse de la base RDS"
  value       = aws_db_instance.main.address
}

output "db_port" {
  description = "Port MySQL"
  value       = aws_db_instance.main.port
}

output "db_name" {
  description = "Nom de la base de donnees"
  value       = aws_db_instance.main.db_name
}
