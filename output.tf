output "flask_ip" {
  value = aws_instance.flask_server.public_ip
}

output "express_ip" {
  value = aws_instance.express_server.public_ip
}