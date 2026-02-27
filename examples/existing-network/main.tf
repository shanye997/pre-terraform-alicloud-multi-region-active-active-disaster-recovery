# Data sources to get existing network resources
data "alicloud_vpcs" "existing" {
  name_regex = var.vpc_name_regex
}

data "alicloud_vswitches" "existing" {
  vpc_id = data.alicloud_vpcs.existing.vpcs[0].id
}

data "alicloud_security_groups" "existing" {
  vpc_id     = data.alicloud_vpcs.existing.vpcs[0].id
  name_regex = var.security_group_name_regex
}

# Data source to get available images
data "alicloud_images" "default" {
  name_regex  = "^ubuntu_20.*64"
  most_recent = true
  owners      = "system"
}

module "ecs_existing_network" {
  source = "../.."

  # Instance configuration - use smaller instance for faster deployment
  number_of_instances = var.number_of_instances
  instance_name       = "existing-network-example"
  instance_type       = var.instance_type
  image_id            = data.alicloud_images.default.images[0].id

  # Use existing network resources
  vpc_id            = data.alicloud_vpcs.existing.vpcs[0].id
  vswitch_id        = data.alicloud_vswitches.existing.vswitches[0].id
  security_group_id = length(data.alicloud_security_groups.existing.groups) > 0 ? data.alicloud_security_groups.existing.groups[0].id : ""
  zone_id           = data.alicloud_vswitches.existing.vswitches[0].zone_id

  # Authentication
  key_name = var.key_pair_name

  # Public IP configuration
  allocate_public_ip = var.allocate_public_ip
  eip_bandwidth      = var.eip_bandwidth

  # Storage configuration
  system_disk_size     = var.system_disk_size
  system_disk_category = var.system_disk_category

  # Tags
  tags = merge(var.tags, {
    Example = "existing-network"
  })
}
