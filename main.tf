terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
      }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "vpc"{
 source = "./modules/vpc"
 vpc_cidr = var.root_vpc_cidr
 vpc_name = var.root_vpc_name
}
module "security_group"{
 source = "./modules/security_group"
 vpc_id =  module.vpc.vpc_id
 security_group_name = var.root_security_group_name 
}
 resource "aws_subnet" "this" {
  vpc_id     = var.vpc_id
  cidr_block = var.cidr_block

  tags = {
    Name = var.subnet_name
  }
}

  vpc_id      = module.vpc.vpc_id
  subnet_name = each.value.subnet_name
  cidr_block  = each.value.cidr_block
}
module "ec2" {
  source = "./modules/ec2"

  for_each = {
    for inst in var.instances : inst.name => inst
  }

  ami_id             = each.value.ami_id
  instance_type      = each.value.instance_type
  security_group_ids = [module.security_group.security_group_id]

  subnet_id = module.subnets[each.key].subnet_id
}



resource "aws_eip" "ec2_eip" {
  for_each = module.ec2

  domain = "vpc"

  tags = {
    Name = "${each.key}-eip"
  }
}
resource "aws_eip_association" "ec2_eip_assoc" {
  for_each = module.ec2

  instance_id   = each.value.instance_id
  allocation_id = aws_eip.ec2_eip[each.key].id
}

