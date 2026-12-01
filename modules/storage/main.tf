# Activation du versioning

resource "aws_s3_bucket_versioning" "main" {
  bucket = var.bucket_name

  versioning_configuration {
    status = "Enabled"
  }
}

# Chiffrement AES256

resource "aws_s3_bucket_server_side_encryption_configuration" "main" {
  bucket = var.bucket_name

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Blocage des acces publics

resource "aws_s3_bucket_public_access_block" "main" {
  bucket = var.bucket_name

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Regles de cycle de vie

resource "aws_s3_bucket_lifecycle_configuration" "main" {
  bucket = var.bucket_name

  depends_on = [
    aws_s3_bucket_versioning.main
  ]

  rule {
    id     = "delete-old-versions"
    status = "Enabled"

    filter {}

    noncurrent_version_expiration {
      noncurrent_days = var.noncurrent_expiration_days
    }
  }

  rule {
    id     = "abort-incomplete-uploads"
    status = "Enabled"

    filter {}

    abort_incomplete_multipart_upload {
      days_after_initiation = 7
    }
  }
}
