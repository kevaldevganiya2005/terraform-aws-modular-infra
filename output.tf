# ~/terraform-project/output.tf
output "dev_instance_ip" {
  value = module.dev-infra.instance_ip
}

output "prod_instance_ip" {
  value = module.prod-infra.instance_ip
}

output "stg_instance_ip" {
  value = module.stg-infra.instance_ip
}
