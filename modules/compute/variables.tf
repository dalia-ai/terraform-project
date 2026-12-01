variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "environment" {
  description = "Environnement"
  type        = string
}

variable "owner" {
  description = "Responsable du projet"
  type        = string
  default     = "cloud-team"
}

variable "instance_type" {
  description = "Type EC2"
  type        = string
  default     = "t3.micro"
}

variable "private_app_subnet_ids" {
  description = "Sous-reseaux applicatifs"
  type        = list(string)
}

variable "app_security_group_id" {
  description = "Security Group EC2"
  type        = string
}

variable "target_group_arn" {
  description = "ARN du Target Group"
  type        = string
}

variable "min_size" {
  description = "Nombre minimal d'instances"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Nombre maximal d'instances"
  type        = number
  default     = 4
}

variable "desired_capacity" {
  description = "Nombre initial d'instances"
  type        = number
  default     = 2
}

variable "cpu_target_value" {
  description = "CPU cible"
  type        = number
  default     = 60
}
