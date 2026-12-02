output "vpc_id" {
  description = "ID of the created VPC."
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID of the public subnet."
  value       = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "ID of the private subnet."
  value       = aws_subnet.private.id
}

output "bastion_public_ip" {
  description = "Public IP address of the bastion instance."
  value       = aws_instance.bastion.public_ip
}

output "private_mysql_host_id" {
  description = "Instance ID of the private host intended for MySQL."
  value       = aws_instance.mysql_host.id
}
