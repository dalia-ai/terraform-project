output "bucket_name" {
  description = "Nom du bucket backend Terraform"
  value       = aws_s3_bucket.terraform_state.id
}

output "bucket_arn" {
  description = "ARN du bucket S3"
  value       = aws_s3_bucket.terraform_state.arn
}

output "aws_region" {
  description = "Region du backend S3"
  value       = var.aws_region
}