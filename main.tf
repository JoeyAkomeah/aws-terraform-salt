provider "aws" {
  region = "us-east-1"
}

# Key Pair (uses your local SSH key)
resource "aws_key_pair" "devops_key" {
  key_name   = "devops-key"
  public_key = file("c:/Users/joeya/.ssh/id_ed25519.pub")
}

# Security Group
resource "aws_security_group" "devops_sg" {
  name = "devops-sg"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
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

# Get latest Ubuntu AMI dynamically (VERY IMPORTANT)
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

# MASTER EC2
resource "aws_instance" "master" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"
  key_name      = aws_key_pair.devops_key.key_name

  vpc_security_group_ids = [aws_security_group.devops_sg.id]

  tags = {
    Name = "Salt-Master"
  }
}

# MINION EC2
resource "aws_instance" "minion" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"
  key_name      = aws_key_pair.devops_key.key_name

  vpc_security_group_ids = [aws_security_group.devops_sg.id]

  tags = {
    Name = "Salt-Minion"
  }
}

# OUTPUT IPS
output "master_ip" {
  value = aws_instance.master.public_ip
}

output "minion_ip" {
  value = aws_instance.minion.public_ip
}


