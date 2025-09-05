
variable "instance_names" {
  type = map
  default = {
    mongodb = "t3.small"
    redis = "t3.micro"
    web = "t3.micro"
  }
}
 

variable "zone_id" {
    type = string
    default = "Z06052533ER7D19715K92"
}

variable "domain_name" {
  default = "adityakonada.site"
}