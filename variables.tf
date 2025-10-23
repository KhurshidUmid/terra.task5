terraform {
  required_version = ">= 1.5.7"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Allowed IP ranges for secure access
variable "allowed_ip_range" {
  description = "List of IP address ranges allowed to access the instances"
  type        = list(string)
}

# VPC and Subnet IDs
variable "vpc_id" {
  description = "VPC ID for the infrastructure"
  type        = string
}

variable "public_subnet_id" {
  description = "Public subnet ID"
  type        = string
}

variable "private_subnet_id" {
  description = "Private subnet ID"
  type        = string
}

# EC2 Instance IDs
variable "public_instance_id" {
  description = "Public EC2 instance ID"
  type        = string
}

variable "private_instance_id" {
  description = "Private EC2 instance ID"
  type        = string
}
