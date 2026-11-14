resource "aws_instance" "web" {
  ami                    = "ami-0055977a6e828a4f4"
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.web.id]

  tags = var.ec2_tags
}

resource "aws_security_group" "web" {
  name        = "web"
  description = "This is SG for web application"

  ingress {
    from_port   = var.from_port
    to_port     = var.to_port
    protocol    = "-1"
    cidr_blocks = var.cidr_blocks
  }

  egress {
    from_port   = var.from_port
    to_port     = var.to_port
    protocol    = "-1"
    cidr_blocks = var.cidr_blocks
  }

  tags = {
    Name = "roboshop-web"
  }
}