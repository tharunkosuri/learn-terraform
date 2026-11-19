resource "aws_instance" "data_source" {
  ami                    = data.aws_ami.joindevops.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.data_source.id]

  tags = var.ec2_tags
}

resource "aws_security_group" "data_source" {
  name        = "data_source"
  description = "This is SG for data_source application"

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
    Name = "roboshop-data_source"
  }
}