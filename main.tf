terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  required_version = ">= 1.0"
}

provider "aws" {
  region = "ap-south-1"
}

provider "aws" {
  alias  = "mumbai2"
  region = "ap-southeast-1"
}

data "aws_ami" "amazon_linux_mumbai" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

data "aws_ami" "amazon_linux_singapore" {
  provider    = aws.mumbai2
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_instance" "mumbai_ec2" {
  ami           = data.aws_ami.amazon_linux_mumbai.id
  instance_type = "t3.micro"

  tags = {
    Name = "Mumbai-EC2"
  }
}

resource "aws_instance" "singapore_ec2" {
  provider      = aws.mumbai2
  ami           = data.aws_ami.amazon_linux_singapore.id
  instance_type = "t3.micro"

  tags = {
    Name = "Singapore-EC2"
  }
}