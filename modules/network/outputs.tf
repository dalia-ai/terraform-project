output "vpc_id" {
  description = "Identifiant du VPC"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "Bloc CIDR du VPC"
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_ids" {
  description = "Identifiants des sous-reseaux publics"
  value       = values(aws_subnet.public)[*].id
}

output "private_app_subnet_ids" {
  description = "Identifiants des sous-reseaux applicatifs"
  value       = values(aws_subnet.private_app)[*].id
}

output "private_db_subnet_ids" {
  description = "Identifiants des sous-reseaux DB"
  value       = values(aws_subnet.private_db)[*].id
}

output "nat_gateway_ids" {
  description = "Identifiants des NAT Gateway"
  value       = values(aws_nat_gateway.main)[*].id
}

output "availability_zones" {
  description = "Zones de disponibilite utilisees"
  value       = var.availability_zones
}