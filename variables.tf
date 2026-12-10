variable "vpc_cidr" {
    description = "CIDR block of VPC"
    type  = string
    default  = "10.0.0.0/16"
}

variable "subnet_cidr" {
    description = "CIDR block of subnet"
    type = string
    default = "10.0.1.0/24"
}

variable "env" {
  description = "Environment"
  type = string
  default = "Prod"
}