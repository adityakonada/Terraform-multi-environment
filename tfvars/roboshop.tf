
#THE ABOVE IS FOR LIST TYPE VARIABLES, WE USED count & special variable = [count.index]

#THE BELOW IS FOR MAP TYPE VARIABLES, WE USE for_each & special vairable = each

resource "aws_instance" "web" {
  for_each = var.instance_names
  ami           = data.aws_ami.centos8.id
  instance_type = each.value #value=t3.micro
  tags = {
    Name = each.key #key = mongodb
  }
}

resource "aws_route53_record" "www" {
  for_each = aws_instance.web # we are iterating output of the above blue code using for_each
  zone_id = var.zone_id
  name    = "${each.key}.${var.domain_name}" #interpolation
  type    = "A"
  ttl     = 1
  records = [startswith(each.key,"web") ? each.value.public_ip : each.value.private_ip ]
}
#we justed startswith(string,prefix) function to grab web-dev or web-prod