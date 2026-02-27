output "instance_id" {
  description = "ID of the ECS instance"
  value       = module.simple_ecs.instance_ids[0]
}

output "instance_private_ip" {
  description = "Private IP address of the instance"
  value       = module.simple_ecs.instance_private_ips[0]
}

output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.simple_ecs.vpc_id
}

output "security_group_id" {
  description = "ID of the created security group"
  value       = module.simple_ecs.security_group_id
}