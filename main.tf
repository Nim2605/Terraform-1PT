locals {
    tags= {
        Env = var.env
        ManagedBy = "Ops"
    }
}

resource "aws_vpc" "my_vpc" {
    cidr_block = var.vpc_cidr

    tags = local.tags
}

resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = var.subnet_cidr

    tags = local.tags
}