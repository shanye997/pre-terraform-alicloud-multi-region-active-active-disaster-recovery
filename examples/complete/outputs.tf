output "instance_ids" {
  description = "List of ECS instance IDs"
  value       = module.ecs_cluster.instance_ids
}

output "instance_names" {
  description = "List of ECS instance names"
  value       = module.ecs_cluster.instance_names
}

output "instance_public_ips" {
  description = "List of public IP addresses"
  value       = module.ecs_cluster.instance_public_ips
}

output "instance_private_ips" {
  description = "List of private IP addresses"
  value       = module.ecs_cluster.instance_private_ips
}

output "vpc_id" {
  description = "ID of the VPC"
  value       = module.ecs_cluster.vpc_id
}

output "security_group_id" {
  description = "ID of the security group"
  value       = module.ecs_cluster.security_group_id
}

output "eip_addresses" {
  description = "List of EIP addresses"
  value       = module.ecs_cluster.eip_addresses
}

output "availability_zone" {
  description = "Availability zone"
  value       = module.ecs_cluster.availability_zone
}