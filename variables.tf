variable "aws_region" {
  description = "AWS region in which resources will be created."
  type        = string
  default     = "ap-south-1"
}

variable "environment" {
  description = "Environment tag."
  type        = string
  default     = "learning"
}

variable "project_name" {
  description = "Prefix used for resource names."
  type        = string
  default     = "cloud-lab"
}

variable "vpc_cidr" {
  description = "CIDR range for the VPC."
  type        = string
  default     = "10.20.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR range for the public subnet."
  type        = string
  default     = "10.20.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR range for the private subnet."
  type        = string
  default     = "10.20.2.0/24"
}

variable "availability_zone" {
  description = "Availability Zone for both subnets. Must be valid in aws_region."
  type        = string
  default     = "ap-south-1a"
}

variable "admin_cidr" {
  description = "Your public IP in CIDR format for SSH access, e.g. 203.0.113.10/32. Replace the example before applying."
  type        = string
  default     = "203.0.113.10/32"

  validation {
    condition     = can(cidrnetmask(var.admin_cidr))
    error_message = "admin_cidr must be a valid IPv4 CIDR block."
  }
}

variable "key_pair_name" {
  description = "Name of an existing EC2 key pair in the selected region."
  type        = string
}

variable "bastion_instance_type" {
  description = "EC2 instance type for the bastion."
  type        = string
  default     = "t3.micro"
}

variable "mysql_instance_type" {
  description = "EC2 instance type for the private MySQL host."
  type        = string
  default     = "t3.micro"
}
