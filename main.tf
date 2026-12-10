locals {
  tags = {
    Env       = var.env
    ManagedBy = "Ops"
    azs = slice(data.aws_availability_zones.available.names, 0, var_count)
  }
}

resource "aws_vpc" "my_vpc" {
  cidr_block = var.vpc_cidr

  tags = merge(local.tags, {
    Name = "${var.env}-vpc"})
}

resource "aws_subnet" "private_subnet" {
    vpc_id = aws_vpc.my_vpc.id
    count = var.az_count
    cidr_block = cidrsubnet(var.vpc_cidr, 8, count.index+ 11)
    availability_zone = locals.azs[count.index]
    map_public_ip_on_launch = false
    tags = merge(local.tags, {
        Name = "${var.env}-private-${count.index +1}"
    })
}

resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.my_vpc.id
  count = var.az_count
  cidr_block              = cidrsubnet(var.vpc_cidr, 8,count.index + 1)
  availability_zone       = locals.azs[count.index]
  map_public_ip_on_launch = true

  tags = merge(local.tags,  {
    Name = "${var.env}-public-${count.index + 1}"
    })
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.my_vpc.id

  tags = merge(local.tags, {
    Name="${var.env}-igw"
    })
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.my_vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = merge(local.tags, {
    Name = "${var.env}-public-rt"
  })
}

resource "aws_route_table_association" "public_assoc" {
  count          = var.az_count
  subnet_id      = aws_subnet.public_subnet[count.index].id
  route_table_id = aws_route_table.public_rt.id
}

data "aws_availability_zones" "available" {
    state = "available"
}