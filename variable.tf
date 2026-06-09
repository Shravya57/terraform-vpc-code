variable "vpc_cidr" {
  type = string
}
variable "public_subnet_cidr" {
  type = string
}
variable "private_subnet_cidr" {
  type = string
}
variable "public_az" {
  type = string
}
variable "private_az" {
  type = string
}
variable "public_rt" {
  type = string
}
variable "private_rt" {
  type = string
}
variable "name_sg" {
  type = string
}
variable "from_port_http" {
  type = number
}
variable "to_port_http" {
  type = number
}
variable "protocol" {
  type = string
}
variable "cidr_block" {
  type = list(string)
}
variable "from_port_ssh" {
  type = number
}
variable "to_port_ssh" {
  type = number
}
variable "from_port" {
  type = number
}
variable "to_port" {
  type = number
}
variable "protocol_egress" {
  type = string
}
variable "bucket_name" {
  type = string
}
variable "ami" {
  type = string
}
variable "instance_type" {
  type = string
}
variable "name_lb" {
  type = string
}
variable "internal_lb" {
  type = bool
}
variable "load_balancer_type" {
  type = string
}
variable "name_tg" {
  type = string
}
variable "port" {
  type = number
}
variable "protocol_tg_lb" {
  type = string
}
variable "path_hc" {
  type = string
}
variable "port_hc" {
  type = string
}
variable "type" {
  type = string
}
variable "matcher" {
  type = string
}

