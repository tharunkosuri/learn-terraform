variable "environment" {
    default = "dev"
}

variable "project" {
    default = "roboshop"
}

variable "instance_type" {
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

variable "instance" {
    type = map
    default = {
      mongodb = {
        instance_type = "t3.micro"
        port_no = 27017
      },
      redis = {
        instance_type = "t3.micro"
        port_no = 6379
      }
     /*  rabbitmq = {
        instance_type = "t3.small"
        port_no = 
      } */
    }
    # "mysql", "rabbitmq", "catalogue", "user", "cart", "shipping", "payment", "frontend"
}

variable "zone_id" {
  default = "Z0810538STDHNRRVG8YJ"
}

variable "domain_name" {
  default = "tharundevops.store"
}