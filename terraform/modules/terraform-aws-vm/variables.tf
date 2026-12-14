variable "region" {
  #default = "eu-central-1" # Frankfurt
  default = "eu-west-1" # Ireland
  #default = "eu-west-2"    # London
  #default = "eu-west-3"    # Paris
  #default = "eu-north-1"   # Stockholm
}

variable "image_owner" {
  type = string
}
variable "image_filter" {
  type = string
}
variable "node_count" {
  type    = number
  default = 1
}
variable "node_name" {
  type = string
}
variable "instance_type" {
  type    = string
  default = "t2.micro"
}
variable "cidr_block" {
  default = "10.0.0.0/16"
}
variable "public_ip" {
  type    = bool
  default = false
}
variable "ssh_access_ip" {
  type        = string
  description = "IP address that we allow SSH access from"
}

variable "timezone" {
  default = "UTC"
}

variable "user_name" {
  default = "student"
}
variable "user_groups" {
  default = "wheel"
}
variable "user_sudo" {
  default = "ALL=(ALL) NOPASSWD: ALL"
}
variable "user_key" {
  default = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEbokJlaIr/WnqPof0h1ydOLGxCKEUea4zDhYETIaFW5"
}