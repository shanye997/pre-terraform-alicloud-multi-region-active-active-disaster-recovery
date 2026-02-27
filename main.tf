# Data sources for current region and account
data "alicloud_regions" "current" {
  current = true
}

data "alicloud_account" "current" {}

# Create VPC if not provided
resource "alicloud_vpc" "default" {
  count      = var.vpc_id == "" ? 1 : 0
  vpc_name   = var.vpc_name
  cidr_block = var.vpc_cidr_block
  tags       = var.tags
}

# Create VSwitch if not provided
resource "alicloud_vswitch" "default" {
  count      = var.vswitch_id == "" ? 1 : 0
  vpc_id     = var.vpc_id == "" ? alicloud_vpc.default[0].id : var.vpc_id
  cidr_block = var.vswitch_cidr_block
  zone_id    = var.zone_id
  tags       = var.tags
}

# Create security group
resource "alicloud_security_group" "default" {
  count                 = var.security_group_id == "" ? 1 : 0
  security_group_name   = var.security_group_name
  description           = var.security_group_description
  vpc_id                = var.vpc_id == "" ? alicloud_vpc.default[0].id : var.vpc_id
  tags                  = var.tags
}

# Create security group rules using for_each
resource "alicloud_security_group_rule" "this" {
  for_each = var.security_group_id == "" ? {
    for idx, rule in concat(
      [for r in var.ingress_rules : merge(r, { type = "ingress" })],
      [for r in var.egress_rules : merge(r, { type = "egress" })]
    ) : "${rule.type}-${rule.protocol}-${rule.port_range}-${idx}" => rule
  } : {}

  type              = each.value.type
  ip_protocol       = each.value.protocol
  nic_type          = "intranet"
  policy            = "accept"
  port_range        = each.value.port_range
  priority          = each.value.priority
  security_group_id = alicloud_security_group.default[0].id
  cidr_ip           = each.value.cidr_ip
  description       = each.value.description
}

# Create ECS instances
resource "alicloud_instance" "default" {
  count                      = var.number_of_instances
  instance_name              = var.number_of_instances > 1 ? format("%s-%03d", var.instance_name, count.index + 1) : var.instance_name
  image_id                   = var.image_id
  instance_type              = var.instance_type
  security_groups            = var.security_group_id != "" ? [var.security_group_id] : [alicloud_security_group.default[0].id]
  vswitch_id                 = var.vswitch_id != "" ? var.vswitch_id : alicloud_vswitch.default[0].id
  internet_max_bandwidth_out = var.internet_max_bandwidth_out
  internet_charge_type       = var.internet_charge_type
  instance_charge_type       = var.instance_charge_type
  password                   = var.password
  key_name                   = var.key_name
  user_data                  = var.user_data
  host_name                  = var.host_name != "" ? var.host_name : var.instance_name
  tags                       = var.tags

  system_disk_category = var.system_disk_category
  system_disk_size     = var.system_disk_size
  system_disk_name     = var.system_disk_name

  dynamic "data_disks" {
    for_each = var.data_disks
    content {
      name                    = data_disks.value.name
      size                    = data_disks.value.size
      category                = data_disks.value.category
      description             = data_disks.value.description
      encrypted               = data_disks.value.encrypted
      snapshot_id             = data_disks.value.snapshot_id
      auto_snapshot_policy_id = data_disks.value.auto_snapshot_policy_id
      delete_with_instance    = data_disks.value.delete_with_instance
    }
  }
}

# Create EIP if needed
resource "alicloud_eip_address" "default" {
  count                = var.allocate_public_ip ? var.number_of_instances : 0
  address_name         = var.number_of_instances > 1 ? format("%s-eip-%03d", var.instance_name, count.index + 1) : format("%s-eip", var.instance_name)
  isp                  = var.eip_isp
  internet_charge_type = var.eip_internet_charge_type
  bandwidth            = var.eip_bandwidth
  tags                 = var.tags
}

# Associate EIP with instances
resource "alicloud_eip_association" "default" {
  count         = var.allocate_public_ip ? var.number_of_instances : 0
  allocation_id = alicloud_eip_address.default[count.index].id
  instance_id   = alicloud_instance.default[count.index].id
}
