terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1" # Región de AWS
}

# 1. Crear el Grupo de Seguridad (Tu Firewall)
resource "aws_security_group" "sg_web" {
  name        = "sg_servidor_web"
  description = "Permitir trafico HTTP controlado"

  ingress {
    description = "HTTP desde mi IP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # En produccion aqui iria solo tu IP
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 2. Crear la Instancia EC2 (El Servidor)
resource "aws_instance" "web_server" {
  ami           = "ami-0c7217cdde317cfec" # Amazon Linux 2023 en us-east-1
  instance_type = "t2.micro"             # Capa gratuita
  vpc_security_group_ids = [aws_security_group.sg_web.id]

  user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y httpd
              systemctl start httpd
              systemctl enable httpd
              echo "<h1>Servidor Seguro Desplegado con Terraform por Christian</h1>" > /var/www/html/index.html
              EOF

  tags = {
    Name = "Servidor-Web-Seguro"
  }
}