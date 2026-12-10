output "vpc_id" {
  value = aws_vpc.my_vpc.id
}

output "public_subnet_id" {
  value = aws_subnet.public_subnet[*].id
}

output "igw_id" {
  value = aws_internet_gateway.igw.id
}

output "rt_id" {
  value = aws_route_table.public_rt.id
}