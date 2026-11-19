resource "aws_route53_record" "roboshop" {
  for_each = aws_instance.roboshop #EC2 output is input to R53
  zone_id = var.zone_id
  name    = "${each.key}.${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = [each.value.private_ip]
  allow_overwrite = true # id records already present then it will not create the new records
}

resource "aws_route53_record" "frontend" {
    count = contains(keys(var.instance), "frontend") ? 1 : 0
    zone_id = var.zone_id
    name = "${var.domain_name}" #tharundevops.store
    type = "A"
    ttl = 1
    records = [lookup(aws_instance.roboshop, "frontend").public_ip]
    allow_overwrite = true
}