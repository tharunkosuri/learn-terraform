resource "aws_instance" "locals_demo" {
  ami                    = var.ami_id
  instance_type          = local.instance_type
  vpc_security_group_ids = [aws_security_group.locals_demo.id]

  tags = local.ec2_tags
}

resource "aws_security_group" "locals_demo" {
  name        = "locals_demo"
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
    Name = "roboshop-locals_demo"
  }
}