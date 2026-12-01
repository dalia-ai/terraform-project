locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}

data "aws_availability_zones" "available" {
  state = "available"
}

#NETWORK 

module "network" {
  source = "../../modules/network"

  project_name = var.project_name
  environment  = var.environment
  vpc_cidr     = var.vpc_cidr

  availability_zones = slice(
    data.aws_availability_zones.available.names, 0, 2
  )

  single_nat_gateway = var.single_nat_gateway
}

#SECURITY

module "security" {
  source = "../../modules/security"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.network.vpc_id
  enable_https = false
}

# ==================== LOAD BALANCER ====================

module "load_balancer" {
  source = "../../modules/load-balancer"

  project_name = var.project_name
  environment  = var.environment

  vpc_id            = module.network.vpc_id
  public_subnet_ids = module.network.public_subnet_ids

  alb_security_group_id = module.security.alb_security_group_id

  health_check_path = "/"
}

# ==================== COMPUTE ====================

module "compute" {
  source = "../../modules/compute"

  project_name = var.project_name
  environment  = var.environment
  owner        = var.owner

  instance_type    = var.instance_type
  min_size         = var.min_size
  max_size         = var.max_size
  desired_capacity = var.desired_capacity
  cpu_target_value = var.cpu_target_value

  private_app_subnet_ids = module.network.private_app_subnet_ids
  app_security_group_id  = module.security.app_security_group_id
  target_group_arn       = module.load_balancer.target_group_arn

  depends_on = [
    module.network,
    module.security,
    module.load_balancer
  ]
}

# ==================== DATABASE ====================

module "database" {
  source = "../../modules/database"

  project_name = var.project_name
  environment  = var.environment

  private_db_subnet_ids = module.network.private_db_subnet_ids
  db_security_group_id  = module.security.db_security_group_id

  db_instance_class       = var.db_instance_class
  allocated_storage       = var.db_allocated_storage
  db_name                 = "cloud5db"
  db_username             = "cloudadmin"
  multi_az                = var.db_multi_az
  backup_retention_period = var.db_backup_retention
}

# ==================== STORAGE ====================

module "storage" {
  source = "../../modules/storage"

  bucket_name = var.storage_bucket_name

  noncurrent_expiration_days = 90
}