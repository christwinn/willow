
output "subnets" {
  value = module.terraform-aws-network.subnets
}
output "security_group" {
  value = module.terraform-aws-network.security_group_id
}

/*output "existing_routes" {
  value = module.terraform-aws-network.existing
}*/