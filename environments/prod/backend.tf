terraform {
  backend "s3" {
    bucket       = "cloud5-tfstate-434256344523"
    key          = "prod/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
