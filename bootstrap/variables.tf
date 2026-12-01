variable "aws_region" {
  description = "Region AWS de deploiement"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nom du projet Terraform"
  type        = string
  default     = "cloud5"
}

variable "owner" {
  description = "Responsable du projet"
  type        = string
  default     = "cloud-team"
}