output "instance_id" {
  description = "ID of the deployed EC2 instance"
  value       = aws_instance.app.id
}

output "public_ip" {
  description = "Public IPv4 address of the EC2 instance"
  value       = aws_instance.app.public_ip
}

output "app_url" {
  description = "URL to access the deployed Nginx web application"
  value       = "http://${aws_instance.app.public_ip}"
}
