provider "aws" {
  region = "eu-north-1"
} 

variable "aws_vpc_cidr_block_var" {
  description = "aws_vpc_cidr_block_var"
}

variable "aws_subnet_cidr_block_var" {
  description = "aws_subnet_cidr_block_var"
}

resource "aws_vpc" "terraform_vpc" {
  cidr_block       = var.aws_vpc_cidr_block_var
  instance_tenancy = "default"

  tags = {
    Name = "terraform_vpc"
  }
}

resource "aws_subnet" "terraform_vpc_subnet" {
  vpc_id     = aws_vpc.terraform_vpc.id
  cidr_block = var.aws_subnet_cidr_block_var
  availability_zone = "eu-north-1a"
  
  tags = {
        Name = "terraform_vpc_subnet"
    }
}

data "aws_vpc" "existed_vpc" {
  default = true
}

resource "aws_subnet" "new_subnet" {
  vpc_id     = data.aws_vpc.existed_vpc.id
  cidr_block = "172.31.48.0/20"
  availability_zone = "eu-north-1a"
  
  tags = {
        Name = "new_subnet"
        env = "pro"
    }
}

output "new_subnet_id" {
  value = aws_subnet.new_subnet.id
}