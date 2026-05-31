output "public_ip" {
  value       = aws_eip.web_eip.public_ip
  description = "Web server public IP"
}

output "instance_id" {
  value = aws_instance.web.id
}