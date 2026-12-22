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