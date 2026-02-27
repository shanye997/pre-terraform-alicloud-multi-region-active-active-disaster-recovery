# Data source to get available zones
data "alicloud_zones" "default" {
  available_instance_type = "ecs.t5-lc2m1.nano"
  available_disk_category = "cloud_efficiency"
}

# Data source to get available images
data "alicloud_images" "default" {
  name_regex  = "^ubuntu_20.*64"
  most_recent = true
  owners      = "system"
}

module "simple_ecs" {
  source = "../.."

  # Basic instance configuration
  instance_name = "simple-example"
  instance_type = "ecs.t5-lc2m1.nano" # Use smaller instance type
  image_id      = data.alicloud_images.default.images[0].id

  # Use default network settings (module will create VPC/VSwitch/SG)
  vpc_name            = "simple-vpc"
  security_group_name = "simple-sg"
  zone_id             = data.alicloud_zones.default.zones[0].id

  # Authentication
  password = var.instance_password

  # No public IP needed for this simple example
  allocate_public_ip = false

  # Basic storage
  system_disk_size     = 20 # Minimum size
  system_disk_category = "cloud_efficiency"

  # Simple tags
  tags = {
    Environment = "test"
    Example     = "simple"
  }
}
