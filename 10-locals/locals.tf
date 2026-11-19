locals { # we can override the variables but locals cannot be overriden
    instance_type = "t3.micro"
    Name = "${var.project}-${var.environment}"
    common_tags = {
        Project = var.project
        Environment = var.environment
        Terraform = "true"
    }
    ec2_tags = merge(
        local.common_tags,
        {
            Name = "${local.Name}-local.demo"
        }
    )
}