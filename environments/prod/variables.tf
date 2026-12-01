variable "aws_region" {
  description = "Region AWS"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nom du projet"
  type        = string
  default     = "cloud5"
}

variable "environment" {
  description = "Environnement"
  type        = string
  default     = "prod"

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "Environnement invalide."
  }
}

variable "owner" {
  description = "Responsable du projet"
  type        = string
  default     = "cloud-team"
}

variable "vpc_cidr" {
  description = "Bloc CIDR du VPC"
  type        = string
  default     = "10.40.0.0/16"
}

variable "single_nat_gateway" {
  description = "Utiliser une seule NAT Gateway"
  type        = bool
  default     = false
}

variable "instance_type" {
  description = "Type des instances EC2"
  type        = string
  default     = "t3.small"
}

variable "min_size" {
  description = "Capacite minimale"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Capacite maximale"
  type        = number
  default     = 6
}

variable "desired_capacity" {
  description = "Capacite initiale"
  type        = number
  default     = 2
}

variable "cpu_target_value" {
  description = "CPU cible"
  type        = number
  default     = 60
}

variable "db_instance_class" {
  description = "Classe de l'instance RDS"
  type        = string
  default     = "db.t3.small"
}

variable "db_allocated_storage" {
  description = "Stockage RDS en Gio"
  type        = number
  default     = 20
}

variable "db_multi_az" {
  description = "Activer RDS Multi-AZ"
  type        = bool
  default     = true
}

variable "db_backup_retention" {
  description = "Conservation des sauvegardes RDS"
  type        = number
  default     = 7
}

variable "storage_bucket_name" {
  description = "Nom du bucket S3 applicatif existant"
  type        = string
  default     = "cloud5-prod-storage-434256344523"
}
