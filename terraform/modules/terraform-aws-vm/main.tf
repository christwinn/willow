# Gather machine images
data "aws_ami" "image_src" {

    most_recent = true
    owners      = [var.image_owner]

    filter {
        name   = "name"
        values = [var.image_filter]
    }
    
}

#networking
resource "aws_vpc" "main" {
  cidr_block = var.cidr_block
}

resource "aws_subnet" "main_subnet" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = aws_vpc.main.cidr_block

  map_public_ip_on_launch = var.public_ip

  tags = {
    Name = "sn-main"
  }
}

# if we want to use the default subnet get the id here, 
# if we are in a module then ports_opened will fails if there are multiple
# data "aws_vpc" "default" {
#    default = true
# }

# Define security group and allow ports for machines
resource "aws_security_group" "ports_opened" {
  name        = "ports_opened"
  description = "Allow inbound traffic"
  vpc_id      = aws_vpc.main.id 
  #vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "TLS to VPC"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH to VPC"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_access_ip]
  }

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

# Create virtual machines ec2
resource "aws_instance" "ec2_instance" {
  
  count         = var.node_count
  ami           = data.aws_ami.image_src.id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.main_subnet.id

  vpc_security_group_ids = [aws_security_group.ports_opened.id]
  
  tags = {
    Name = "${var.node_name}-${count.index}" 
  }
  
  user_data = templatefile(
    "${path.module}/templates/user_data.tftpl", {
      user_name:   var.user_name, 
      user_groups: var.user_groups,
      user_sudo:   var.user_sudo,
      user_key:    var.user_key,
      timezone:    var.timezone
  })

}

