resource "aws_instance" "state_demo" {
  ami                    = data.aws_ami.joindevops.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.state_demo.id]

  tags = var.ec2_tags
}

resource "aws_security_group" "state_demo" {
  name        = "state_demo"
  description = "This is SG for state_demo application"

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
    Name = "roboshop-state_demo"
  }
}