variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "environment" {
  description = "Environnement"
  type        = string
}

variable "private_db_subnet_ids" {
  description = "Sous-reseaux prives DB"
  type        = list(string)
}

variable "db_security_group_id" {
  description = "Security Group RDS"
  type        = string
}

variable "db_instance_class" {
  description = "Classe de l'instance RDS"
  type        = string
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  description = "Stockage en Gio"
  type        = number
  default     = 20

  validation {
    condition     = var.allocated_storage >= 20
    error_message = "Le stockage minimal est de 20 Gio."
  }
}

variable "db_name" {
  description = "Nom de la base de donnees"
  type        = string
  default     = "cloud5db"
}

variable "db_username" {
  description = "Utilisateur administrateur"
  type        = string
  default     = "cloudadmin"
}

variable "multi_az" {
  description = "Activer le deploiement Multi-AZ"
  type        = bool
  default     = false
}

variable "backup_retention_period" {
  description = "Duree de conservation des sauvegardes"
  type        = number
  default     = 1
}
