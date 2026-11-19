variable "instance_type" { # we can override the variables and locals cannot be overriden
  type        = string
  default     = "t3.micro"
  description = "This is the instance type for web application"

  validation {
    condition = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
    error_message = "The instance type must be one of :: t3.micro , t3.small , t3.medium. "
  }
}

variable "ami_id" {
  type        = string
  default     = "ami-0055977a6e828a4f4"
  description = "This is the ami id for web application"
}

variable "project" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}

/* variable "ec2_tags" {
  default = {
    Name = "roboshop-dev"
  }
} */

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