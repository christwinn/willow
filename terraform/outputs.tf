/** 
output "lib-virt-rhel-machine-id" {
    value = module.terraform-libvirt-rh.virtual_machine_id
}
output "lib-virt-rhel-instructions" { 
    value = module.terraform-libvirt-rh.instructions
}
output "lib-virt-ubuntu-machine-id" {
    value = module.terraform-libvirt-ubuntu.virtual_machine_id
}
output "lib-virt-ubuntu-instructions" {
    value = module.terraform-libvirt-ubuntu.instructions
}
*/

output "aws-rhel-image-id" {
    value = module.terraform-aws-rhel.aws-image-id
}
output "aws-hello" {
    value = module.terraform-aws-rhel.aws-hello
}
output "aws-rhel-security_group" {
    value = module.terraform-aws-rhel.security_group
}

output "aws-ubuntu-image-id" {
    value = module.terraform-aws-ubuntu.aws-image-id
}
output "aws-ubuntu-security_group" {
    value = module.terraform-aws-ubuntu.security_group
}