variable "bucket_name" {
  description = "Nom du bucket S3 existant"
  type        = string
}

variable "noncurrent_expiration_days" {
  description = "Conservation des anciennes versions"
  type        = number
  default     = 90

  validation {
    condition     = var.noncurrent_expiration_days > 0
    error_message = "La duree doit etre positive."
  }
}
