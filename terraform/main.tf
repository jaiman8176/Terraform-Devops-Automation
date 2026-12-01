terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.73.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}
# find ami id for amazon linux 2023
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}
resource "aws_instance" "my_instance" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public_subnet.id
  key_name                    = "ssh-keys"
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.web.id]
  root_block_device {
      volume_size = 10
      volume_type = "gp3"
    }
  user_data = <<-EOF
  #!/bin/bash
    dnf install -y docker
    systemctl enable --now docker
    usermod -aG docker ec2-user
    sudo dnf install vim -y
    sudo mkdir -p /usr/local/lib/docker/cli-plugins
    sudo curl -SL https://github.com/docker/compose/releases/latest/download/docker-compose-linux-x86_64 \
  -o /usr/local/lib/docker/cli-plugins/docker-compose
    sudo chmod +x /usr/local/lib/docker/cli-plugins/docker-compose
    docker network create monitoring
    sudo dnf install git -y
    git clone https://github.com/jaiman8176/monitering-setup.git
  EOF

  depends_on = [aws_internet_gateway.my_igw, aws_route_table_association.public_subnet_association]
  tags = {
    Name = "devops-project2-instance"
  }
}
