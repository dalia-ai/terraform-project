output "bucket_name" {
  description = "Nom du bucket S3"
  value       = var.bucket_name
}

output "bucket_arn" {
  description = "ARN du bucket S3"
  value       = "arn:aws:s3:::${var.bucket_name}"
}
