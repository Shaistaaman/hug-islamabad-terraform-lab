variable "aws_region" {
  description = "AWS region where the demo app will be deployed"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type (Free Tier eligible in most regions)"
  type        = string
  default     = "t2.micro"
}

variable "project_name" {
  description = "Project prefix for tagging and naming AWS resources"
  type        = string
  default     = "hug-islamabad-web"
}
