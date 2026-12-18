variable "instance_type" {
  type        = map
  default = {
    dev = "t3.micro"
    prod = "t3.medium"
    uat = "t3.small"
  }
}

/* variable "ami_id" {
  type        = string
  default     = "ami-0055977a6e828a4f4"
  description = "This is the ami id for data_source application"
} */

variable "ec2_tags" {
  type = map
  default = {
    Name        = "roboshop-workspaces-demo"
    Environment = "dev"
    Terraform   = "true"
    Project     = "roboshop"
    Component   = "workspaces-demo"

  }
}

variable "cidr_blocks" {
  type    = list(any)
  default = ["0.0.0.0/0"]
}

variable "from_port" {
  type    = number
  default = 0
}

variable "to_port" {
  type    = number
  default = 0
}