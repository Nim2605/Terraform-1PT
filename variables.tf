variable "vpc_cidr" {
  description = "CIDR block of VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "az_count" {
  description = "Availabilty Zone"
  type = number
  default = 2
}

variable "env" {
  description = "Environment"
  type        = string
}