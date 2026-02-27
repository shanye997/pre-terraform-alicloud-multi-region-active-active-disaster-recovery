# Instance outputs
output "instance_ids" {
  description = "List of instance IDs"
  value       = alicloud_instance.default[*].id
}

output "instance_names" {
  description = "List of instance names"
  value       = alicloud_instance.default[*].instance_name
}

output "instance_public_ips" {
  description = "List of public IP addresses assigned to the instances"
  value       = alicloud_instance.default[*].public_ip
}

output "instance_private_ips" {
  description = "List of private IP addresses assigned to the instances"
  value       = alicloud_instance.default[*].private_ip
}

output "instance_status" {
  description = "List of instance status"
  value       = alicloud_instance.default[*].status
}

# Network outputs
output "vpc_id" {
  description = "ID of the VPC"
  value       = var.vpc_id != "" ? var.vpc_id : (length(alicloud_vpc.default) > 0 ? alicloud_vpc.default[0].id : null)
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  value       = var.vpc_id != "" ? null : (length(alicloud_vpc.default) > 0 ? alicloud_vpc.default[0].cidr_block : null)
}

output "vswitch_id" {
  description = "ID of the VSwitch"
  value       = var.vswitch_id != "" ? var.vswitch_id : (length(alicloud_vswitch.default) > 0 ? alicloud_vswitch.default[0].id : null)
}

output "vswitch_cidr_block" {
  description = "CIDR block of the VSwitch"
  value       = var.vswitch_id != "" ? null : (length(alicloud_vswitch.default) > 0 ? alicloud_vswitch.default[0].cidr_block : null)
}

output "availability_zone" {
  description = "Availability zone where resources are created"
  value       = var.zone_id
}

# Security group outputs
output "security_group_id" {
  description = "ID of the security group"
  value       = var.security_group_id != "" ? var.security_group_id : (length(alicloud_security_group.default) > 0 ? alicloud_security_group.default[0].id : null)
}

output "security_group_name" {
  description = "Name of the security group"
  value       = var.security_group_id != "" ? null : (length(alicloud_security_group.default) > 0 ? alicloud_security_group.default[0].security_group_name : null)
}

# EIP outputs
output "eip_addresses" {
  description = "List of EIP addresses"
  value       = var.allocate_public_ip ? alicloud_eip_address.default[*].ip_address : []
}

output "eip_ids" {
  description = "List of EIP allocation IDs"
  value       = var.allocate_public_ip ? alicloud_eip_address.default[*].id : []
}

# Data source outputs
output "image_id" {
  description = "ID of the image used for instances"
  value       = var.image_id
}

output "instance_type" {
  description = "Instance type used for instances"
  value       = var.instance_type
}

# Resource counts
output "number_of_instances" {
  description = "Number of instances created"
  value       = length(alicloud_instance.default)
}

output "number_of_eips" {
  description = "Number of EIPs created"
  value       = length(alicloud_eip_address.default)
}

# Tags output
output "tags" {
  description = "Tags applied to resources"
  value       = var.tags
}