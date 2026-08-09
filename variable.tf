variable "root_vpc_cidr" {
  type = string
}

variable "root_vpc_name" {
  type = string
}

variable "root_security_group_name" {
  type = string
}

variable "instances" {
  type = list(object({
    name          = string
    instance_type = string
    subnet_name   = string
    cidr_block    = string
    ami_id        = string
  }))
}