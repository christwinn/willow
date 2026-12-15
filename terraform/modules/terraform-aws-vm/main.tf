# Gather machine images
data "aws_ami" "image_src" {

  most_recent = true
  owners      = [var.image_owner]

  filter {
    name   = "name"
    values = [var.image_filter]
  }

}

# Create virtual machines ec2
resource "aws_instance" "ec2_instance" {

  count         = var.node_count
  ami           = data.aws_ami.image_src.id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id

  vpc_security_group_ids = [var.security_group_id]

  tags = {
    Name = "${var.node_name}-${count.index}"
  }

  user_data = templatefile(
    "${path.module}/templates/user_data.tftpl",
    {
      user_name : var.user_name,
      user_groups : var.user_groups,
      user_sudo : var.user_sudo,
      user_key : var.user_key,
      timezone : var.timezone
    }
  )

}

