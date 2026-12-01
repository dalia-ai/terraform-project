locals {
  name = "${var.project_name}-${var.environment}"

  zones = {
    for index, zone in var.availability_zones :
    tostring(index) => zone
  }

  nat_zones = {
    for key, zone in local.zones :
    key => zone if !var.single_nat_gateway || key == "0"
  }
}

# 1. VPC


resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${local.name}-vpc"
  }
}


# 2. Sous-reseaux publics


resource "aws_subnet" "public" {
  for_each = local.zones

  vpc_id                  = aws_vpc.main.id
  availability_zone       = each.value
  cidr_block              = cidrsubnet(var.vpc_cidr, 8, tonumber(each.key) + 1)
  map_public_ip_on_launch = false

  tags = {
    Name = "${local.name}-public-${each.value}"
    Tier = "Public"
  }
}


# 3. Sous-reseaux prives applicatifs


resource "aws_subnet" "private_app" {
  for_each = local.zones

  vpc_id                  = aws_vpc.main.id
  availability_zone       = each.value
  cidr_block              = cidrsubnet(var.vpc_cidr, 8, tonumber(each.key) + 11)
  map_public_ip_on_launch = false

  tags = {
    Name = "${local.name}-private-app-${each.value}"
    Tier = "Application"
  }
}

# 4. Sous-reseaux prives base de donnees


resource "aws_subnet" "private_db" {
  for_each = local.zones

  vpc_id                  = aws_vpc.main.id
  availability_zone       = each.value
  cidr_block              = cidrsubnet(var.vpc_cidr, 8, tonumber(each.key) + 21)
  map_public_ip_on_launch = false

  tags = {
    Name = "${local.name}-private-db-${each.value}"
    Tier = "Database"
  }
}

# 5. Internet Gateway


resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${local.name}-igw"
  }
}


# 6. Elastic IP


resource "aws_eip" "nat" {
  for_each = local.nat_zones

  domain = "vpc"

  tags = {
    Name = "${local.name}-nat-eip-${each.key}"
  }
}


# 7. NAT Gateway


resource "aws_nat_gateway" "main" {
  for_each = local.nat_zones

  allocation_id = aws_eip.nat[each.key].id
  subnet_id     = aws_subnet.public[each.key].id

  depends_on = [aws_internet_gateway.main]

  tags = {
    Name = "${local.name}-nat-${each.key}"
  }
}

# 8. Table de routage publique


resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name = "${local.name}-public-rt"
  }
}

resource "aws_route_table_association" "public" {
  for_each = aws_subnet.public

  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}


# 9. Tables de routage privees applicatives


resource "aws_route_table" "private_app" {
  for_each = local.zones

  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"

    nat_gateway_id = aws_nat_gateway.main[
      var.single_nat_gateway ? "0" : each.key
    ].id
  }

  tags = {
    Name = "${local.name}-private-app-rt-${each.key}"
  }
}

resource "aws_route_table_association" "private_app" {
  for_each = aws_subnet.private_app

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private_app[each.key].id
}

# 10. Table de routage privee DB


resource "aws_route_table" "private_db" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${local.name}-private-db-rt"
  }
}

resource "aws_route_table_association" "private_db" {
  for_each = aws_subnet.private_db

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private_db.id
}