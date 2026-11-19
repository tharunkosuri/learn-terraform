variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "This is the instance type for web application"

  validation {
    condition = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
    error_message = "The instance type must be one of :: t3.micro , t3.small , t3.medium. "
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
    Name        = "roboshop-data_source"
    Environment = "dev"
    Terraform   = "true"
    Project     = "roboshop"
    Component   = "data_source"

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