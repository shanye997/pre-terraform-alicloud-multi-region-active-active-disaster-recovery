output "instance_ids" {
  description = "List of ECS instance IDs"
  value       = module.ecs_existing_network.instance_ids
}

output "instance_public_ips" {
  description = "List of public IP addresses"
  value       = module.ecs_existing_network.instance_public_ips
}

output "instance_private_ips" {
  description = "List of private IP addresses"
  value       = module.ecs_existing_network.instance_private_ips
}

output "used_vpc_id" {
  description = "ID of the VPC used"
  value       = data.alicloud_vpcs.existing.vpcs[0].id
}

output "used_vswitch_id" {
  description = "ID of the VSwitch used"
  value       = data.alicloud_vswitches.existing.vswitches[0].id
}

output "used_security_group_id" {
  description = "ID of the security group used"
  value       = length(data.alicloud_security_groups.existing.groups) > 0 ? data.alicloud_security_groups.existing.groups[0].id : "created-new"
}

output "eip_addresses" {
  description = "List of EIP addresses"
  value       = module.ecs_existing_network.eip_addresses
}