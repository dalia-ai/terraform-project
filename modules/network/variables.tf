variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "environment" {
  description = "Environnement de deploiement"
  type        = string

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "L'environnement doit etre dev, test ou prod."
  }
}

variable "vpc_cidr" {
  description = "Bloc CIDR du VPC"
  type        = string
  default     = "10.20.0.0/16"

  validation {
    condition     = can(cidrsubnet(var.vpc_cidr, 8, 22))
    error_message = "Le bloc CIDR doit permettre la creation des sous-reseaux."
  }
}

variable "availability_zones" {
  description = "Zones de disponibilite"
  type        = list(string)

  validation {
    condition = (
      length(var.availability_zones) == 2 &&
      length(distinct(var.availability_zones)) == 2
    )
    error_message = "Deux zones distinctes sont necessaires."
  }
}

variable "single_nat_gateway" {
  description = "Utiliser une seule NAT Gateway"
  type        = bool
  default     = true
}