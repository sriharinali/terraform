resource "aws_instance" "this" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = var.security_group_ids
  subnet_id              = var.subnet_id
  availability_zone = "us-east-1a"
  tags = {
    Name = "ec2-server"
  }
}






