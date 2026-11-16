output "instances_info" {
    value = aws_instance.roboshop[0].public_ip
    sensitive = false
}