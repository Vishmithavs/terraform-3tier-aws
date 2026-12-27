variable "project_name" {
  description = "Name of the Terraform project"
  type        = string
  default     = "Terraform-3tier-app"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Availability zones"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

variable "db_password" {
  description = "RDS database password"
  type        = string
  sensitive   = true
}