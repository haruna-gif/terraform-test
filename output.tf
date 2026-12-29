output "aws_ami_id" {
    value = module.myapp-web-server.AMI
}

output "ec2_public_ip" {
    value = module.myapp-web-server.instance
}