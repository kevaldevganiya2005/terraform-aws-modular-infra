# ~/terraform-project/infra-app/output.tf
output "instance_ip" {
  value = aws_instance.my_instance[*].public_ip
}
