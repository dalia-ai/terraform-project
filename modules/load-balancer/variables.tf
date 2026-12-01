variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "environment" {
  description = "Environnement de deploiement"
  type        = string

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "Environnement invalide."
  }
}

variable "vpc_id" {
  description = "Identifiant du VPC"
  type        = string
}

variable "public_subnet_ids" {
  description = "Identifiants des sous-reseaux publics"
  type        = list(string)

  validation {
    condition     = length(distinct(var.public_subnet_ids)) >= 2
    error_message = "Deux sous-reseaux publics sont necessaires."
  }
}

variable "alb_security_group_id" {
  description = "Security Group du Load Balancer"
  type        = string
}

variable "health_check_path" {
  description = "Chemin utilise pour le Health Check"
  type        = string
  default     = "/"
}