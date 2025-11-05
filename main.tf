#This Terraform Code Deploys Basic VPC Infra.
provider "aws" {
  region = var.aws_region
}

resource "aws_vpc" "tf-functions-demo" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  tags = {
    Name         = local.Name
    Owner        = local.Owner
    Cost_Center  = local.cost_center
    Team_DL      = local.team_DL
    Environment  = local.environment
    Project_Name = local.project_name
  }
}

resource "aws_internet_gateway" "default" {
  vpc_id = aws_vpc.tf-functions-demo.id
  tags = {
    Name = "${var.vpc_name}-IGW"
  }
}

resource "aws_subnet" "Public-Subnet" {
  count             = 3
  vpc_id            = aws_vpc.tf-functions-demo.id
  cidr_block        = element(var.public_subnet_cidr, count.index)
  availability_zone = element(var.azs, count.index)

  tags = {
    Name = "${var.vpc_name}-public-subnet-${count.index + 1}"
  }
}

resource "aws_route_table" "terraform-public-rt" {
  vpc_id = aws_vpc.tf-functions-demo.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.default.id
  }

  tags = {
    Name = "${var.vpc_name}-public-rt"
  }
}

resource "aws_route_table_association" "terraform-public-rta" {
  count          = length(aws_subnet.Public-Subnet[*].id)
  subnet_id      = element(aws_subnet.Public-Subnet[*].id, count.index)
  route_table_id = aws_route_table.terraform-public-rt.id
}

