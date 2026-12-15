
# Networking
resource "aws_vpc" "main" {

  cidr_block           = var.vpc_cidr_block
  enable_dns_hostnames = true
  enable_dns_support   = true

}

# Define security group and allow ports for machines
resource "aws_security_group" "ports_opened" {

  name        = "ports_opened"
  description = "Allow inbound and outbound traffic"
  vpc_id      = aws_vpc.main.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ports_opened"
  }

}

# Loop thru var.ingress and assign ingress rules
resource "aws_vpc_security_group_ingress_rule" "ingress" {

  for_each = var.ingress

  security_group_id = aws_security_group.ports_opened.id

  from_port   = each.value.port
  to_port     = each.value.port
  ip_protocol = each.value.protocol
  cidr_ipv4   = each.value.cidr_allow

}

# Create subnet
resource "aws_subnet" "main_subnet" {

  for_each = var.subnet_cidr_blocks

  vpc_id     = aws_vpc.main.id
  cidr_block = each.value.cidr_block

  map_public_ip_on_launch = each.value.public_ip

  tags = {
    Name = "subnet-${each.key}"
  }

}

# Attach igw for ingress
resource "aws_internet_gateway" "igw" {

  vpc_id = aws_vpc.main.id

  tags = {
    Name = "MyIGW"
  }

}

# Create a route table
resource "aws_route_table" "rt" {

  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

}

resource "aws_route_table_association" "rt_subnet_association" {

  for_each = aws_subnet.main_subnet

  subnet_id      = aws_subnet.main_subnet[each.key].id
  route_table_id = aws_route_table.rt.id

}
