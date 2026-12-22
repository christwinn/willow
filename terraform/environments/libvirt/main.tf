variable "public_key" {
  default = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILepyTyiIFO9GWWZpxoWRcydSHXgbpSgsu3IoADF5oC/"
}

module "terraform-libvirt-rh" {

  source      = "../../modules/terraform-libvirt-vm"
  node_name   = "node-"
  node_count  = 4
  node_domain = "rhel.example.com"
  base_image  = "file:///media/iso/rhel10.qcow2"
  user_key    = var.public_key

}
/*
module "terraform-libvirt-ubuntu" {

  source             = "./modules/terraform-libvirt-vm"
  node_name          = "ubuntu"
  node_count         = 2
  base_image         = "https://cloud-images.ubuntu.com/jammy/current/jammy-server-cloudimg-amd64.img"
  node_vol_disk_size = 5368709120
  user_key          = var.public_key
  
}*/
/*
variable "my_ip" {
  default = "81.78.113.224/32"
}
variable "aws_region" {
  default = "eu-west-1"
}

module "terraform-aws-network" {
  source         = "./modules/terraform-aws-network"
  ssh_access_ip  = var.my_ip
  region         = var.aws_region
  public_ip      = true
  vpc_cidr_block = "10.0.0.0/16"
  subnet_cidr_blocks = {
    "16" = {
      cidr_block = "10.0.16.0/20",
      public_ip  = true
    },
    "32" = {
      cidr_block = "10.0.32.0/20",
      public_ip  = false
    }
  }
  ingress = {
    "SSH" = {
      port       = 22,
      protocol   = "tcp"
      cidr_allow = var.my_ip
    },
    "HTTP" = {
      port       = 80,
      protocol   = "tcp"
      cidr_allow = "0.0.0.0/0"
    }
  }
}

module "terraform-aws-rhel" {
  source            = "./modules/terraform-aws-vm"
  image_owner       = "309956199498"
  image_filter      = "RHEL-10.1.0_HVM-20260331-x86_64-0-Hourly2-GP3"
  node_name         = "rhel"
  node_count        = 1
  region            = var.aws_region
  subnet_id         = module.terraform-aws-network.subnets["16"].id
  security_group_id = module.terraform-aws-network.security_group_id
  user_key          = var.public_key
}

module "terraform-aws-ubuntu" {
  source            = "./modules/terraform-aws-vm"
  image_owner       = "099720109477"
  image_filter      = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
  node_name         = "ubuntu"
  node_count        = 1
  region            = var.aws_region
  subnet_id         = module.terraform-aws-network.subnets["32"].id
  security_group_id = module.terraform-aws-network.security_group_id
  user_key          = var.public_key
}
*/