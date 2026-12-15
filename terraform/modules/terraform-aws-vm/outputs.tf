output "aws-image-id" {
  value       = data.aws_ami.image_src.id
  description = "Base AMI Id"
}

output "aws-hello" {
  value       = "Hello World"
  description = "Rhel Id"
}
