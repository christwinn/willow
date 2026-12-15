
output "security_group" {
  value = aws_security_group.ports_opened.id
}

output "subnets" {
  value = aws_subnet.main_subnet
}

output "security_group_id" {
  value = aws_security_group.ports_opened.id
}

/*output "existing" {
  value = data.aws_route_table.assn
}*/