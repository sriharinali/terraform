output "subnet_id" {
  description = "The ID of the created VPC"
  value       = aws_subnet.this.id
}