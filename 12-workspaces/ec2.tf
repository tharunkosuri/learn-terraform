resource "aws_instance" "workspaces_demo" {
  ami                    = data.aws_ami.joindevops.id
  instance_type          = lookup(var.instance_type, terraform.workspace)
  vpc_security_group_ids = [aws_security_group.workspaces_demo.id]

  tags = var.ec2_tags
}

resource "aws_security_group" "workspaces_demo" {
  name        = "workspaces_demo-${terraform.workspace}"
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
    Name = "roboshop-workspaces_demo-${terraform.workspace}"
  }

  lifecycle {
    create_before_destroy = true
  }
}