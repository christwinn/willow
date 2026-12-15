variable "region" {
  #default = "eu-central-1" # Frankfurt
  default = "eu-west-1" # Ireland
  #default = "eu-west-2"    # London
  #default = "eu-west-3"    # Paris
  #default = "eu-north-1"   # Stockholm
}

variable "vpc_cidr_block" {
  default = "10.0.0.0/16"
}
variable "subnet_cidr_blocks" {
  type        = map(any)
  description = <<EOF
   "subnet_cidr_blocks = {
      "16" = {
        cidr_block = "10.0.16.0/20",
        public_ip  = true
      },
      "32" = {
        cidr_block = "10.0.32.0/20", 
        public_ip  = false
      }
    }"
  EOF
}

variable "ingress" {
  type        = map(any)
  description = <<EOF
   "ingress = {
    "SSH"  = {
      port       = 22,
      protocol   = "tcp"
      cidr_allow = [var.ssh_access_ip]
    },
    "HTTP" = {
      port       = 80,
      protocol   = "tcp"
      cidr_allow = ["0.0.0.0/0"]
    }
  }"
  EOF
}

variable "public_ip" {
  type    = bool
  default = false
}
variable "ssh_access_ip" {
  type        = string
  description = "IP address that we allow SSH access from"
}

