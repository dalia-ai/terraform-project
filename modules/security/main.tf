locals {
  name = "${var.project_name}-${var.environment}"
}

# 1. Security Group du Load Balancer


resource "aws_security_group" "alb" {
  name        = "${local.name}-alb-sg"
  description = "Security group for Application Load Balancer"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${local.name}-alb-sg"
  }
}

# Autoriser HTTP depuis Internet

resource "aws_vpc_security_group_ingress_rule" "alb_http" {
  security_group_id = aws_security_group.alb.id
  description       = "Allow HTTP from Internet"

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"
}

# Autoriser HTTPS si active

resource "aws_vpc_security_group_ingress_rule" "alb_https" {
  count = var.enable_https ? 1 : 0

  security_group_id = aws_security_group.alb.id
  description       = "Allow HTTPS from Internet"

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"
}

# Autoriser le ALB a contacter les instances

resource "aws_vpc_security_group_egress_rule" "alb_to_app" {
  security_group_id            = aws_security_group.alb.id
  referenced_security_group_id = aws_security_group.app.id

  description = "Allow traffic to application instances"
  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"
}

# ==================================================
# 2. Security Group des instances applicatives
# ==================================================

resource "aws_security_group" "app" {
  name        = "${local.name}-app-sg"
  description = "Security group for application instances"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${local.name}-app-sg"
  }
}

# Autoriser HTTP uniquement depuis le ALB

resource "aws_vpc_security_group_ingress_rule" "app_from_alb" {
  security_group_id            = aws_security_group.app.id
  referenced_security_group_id = aws_security_group.alb.id

  description = "Allow HTTP from Load Balancer"
  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"
}

# Autoriser les mises a jour et installations

resource "aws_vpc_security_group_egress_rule" "app_internet" {
  for_each = toset(["80", "443"])

  security_group_id = aws_security_group.app.id
  description       = "Allow outbound web traffic"

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = tonumber(each.value)
  to_port     = tonumber(each.value)
  ip_protocol = "tcp"
}

# Autoriser les connexions vers MySQL

resource "aws_vpc_security_group_egress_rule" "app_to_db" {
  security_group_id            = aws_security_group.app.id
  referenced_security_group_id = aws_security_group.db.id

  description = "Allow MySQL connections"
  from_port   = 3306
  to_port     = 3306
  ip_protocol = "tcp"
}

# ==================================================
# 3. Security Group de la base de donnees
# ==================================================

resource "aws_security_group" "db" {
  name        = "${local.name}-db-sg"
  description = "Security group for RDS database"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${local.name}-db-sg"
  }
}

# Autoriser MySQL uniquement depuis les instances

resource "aws_vpc_security_group_ingress_rule" "db_from_app" {
  security_group_id            = aws_security_group.db.id
  referenced_security_group_id = aws_security_group.app.id

  description = "Allow MySQL from application instances"
  from_port   = 3306
  to_port     = 3306
  ip_protocol = "tcp"
}