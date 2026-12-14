/*module "terraform-libvirt-rh" {

    source      = "./modules/terraform-libvirt-vm"
    node_name   = "node"
    node_count  = 5
    node_domain = "rhel.example.com"
    base_image  = "file:///media/iso/rhel10.qcow2"

}

module "terraform-libvirt-ubuntu" {

    source     = "./modules/terraform-libvirt-vm"
    # wierdly 1st time I ran this the ubuntu failed to get ip!
    # destroy and apply fixed with no changes! 
    node_name  = "ubuntu"
    node_count = 3
    base_image = "https://cloud-images.ubuntu.com/jammy/current/jammy-server-cloudimg-amd64.img"
    node_vol_disk_size = 5368709120

}*/
variable my_ip {
    default = "81.78.113.224/32"
}
variable aws_region {
    default = "eu-west-1"
}
module "terraform-aws-rhel" {
    source        = "./modules/terraform-aws-vm"
    image_owner   = "309956199498"
    image_filter  = "RHEL-10.1.0_HVM-20260331-x86_64-0-Hourly2-GP3"
    node_name     = "rhel"
    node_count    = 2
    ssh_access_ip = var.my_ip
    region        = var.aws_region
    public_ip     = true
}
module "terraform-aws-ubuntu" {
    source        = "./modules/terraform-aws-vm"
    image_owner   = "099720109477"
    image_filter  = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
    node_name     = "ubuntu"
    node_count    = 2
    ssh_access_ip = var.my_ip
    region        = var.aws_region
    public_ip     = true
}
