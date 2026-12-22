
output "lib-virt-rhel-machine-id" {
    value = module.terraform-libvirt-rh.virtual_machine_id
}
output "lib-virt-rhel-instructions" { 
    value = module.terraform-libvirt-rh.instructions
}
/*
output "lib-virt-ubuntu-machine-id" {
    value = module.terraform-libvirt-ubuntu.virtual_machine_id
}
output "lib-virt-ubuntu-instructions" {
    value = module.terraform-libvirt-ubuntu.instructions
}
*/
