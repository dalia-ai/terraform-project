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

variable "enable_https" {
  description = "Autoriser le trafic HTTPS sur le ALB"
  type        = bool
  default     = false
}