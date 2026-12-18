resource "aws_security_group" "web" {
  name        = var.project_name
  description = "Allow inbound HTTP traffic on port 80 and all outbound traffic"

  ingress {
    description = "HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "All outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = var.project_name
    Event   = "HashiCorp User Group Islamabad"
    Managed = "Terraform"
  }
}
