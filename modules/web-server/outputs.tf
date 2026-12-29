output "default-sg" {
    value = aws_default_security_group.myapp_default_sg
}

output "AMI" {
  value = data.aws_ami.latest-amazon-linux-image
}

output "instance" {
  value = aws_instance.myapp-server.public_ip
}