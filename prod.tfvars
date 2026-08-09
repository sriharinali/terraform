root_vpc_cidr           = "10.0.0.0/16"
root_vpc_name           = "prod-vpc_final"
root_security_group_name = "prod-sg_final"

instances = [
  {
    name          = "ubuntu"
    instance_type = "t3.micro"
    subnet_name   = "web-subnet"
    cidr_block    = "10.0.1.0/24"
    ami_id        = "ami-0b6d9d3d33ba97d99"
  },
  {
    name          = "rhel"
    instance_type = "t3.small"
    subnet_name   = "app-subnet"
    cidr_block    = "10.0.2.0/24"
    ami_id        = "ami-00adafae70b8029d8"
  }
]
