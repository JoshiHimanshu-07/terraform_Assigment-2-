terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
provider "aws" {
  region     = "ap-south-1"
  access_key = var.access_key
  secret_key = var.secret_key
}

resource "aws_security_group" "allow_web" {
  name = "allow_web_traffic"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Flask
  ingress {
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Express
  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# ------------------ FLASK EC2 ------------------
resource "aws_instance" "flask_server" {
  ami           = "ami-05d2d839d4f73aafb"
  instance_type = "t3.micro"
  key_name      = var.key_name

  security_groups = [aws_security_group.allow_web.name]

  user_data = file("userdata/flask.sh")

  tags = {
    Name = "Flask"
  }
}

# ------------------ EXPRESS EC2 ------------------
resource "aws_instance" "express_server" {
  ami           = "ami-05d2d839d4f73aafb"
  instance_type = "t3.micro"
  key_name      = var.key_name

  security_groups = [aws_security_group.allow_web.name]

  user_data = file("userdata/express.sh")

  tags = {
    Name = "Express"
  }
}

