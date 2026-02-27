# Data source to get available zones
data "alicloud_zones" "default" {
  available_instance_type = "ecs.t5-lc2m1.small"
  available_disk_category = "cloud_efficiency"
}

# Data source to get available images
data "alicloud_images" "default" {
  name_regex  = "^ubuntu_20.*64"
  most_recent = true
  owners      = "system"
}

module "ecs_cluster" {
  source = "../.."

  # Instance configuration - reduced for faster deployment
  number_of_instances = 1 # Reduced from 2 to 1
  instance_name       = "complete-example"
  instance_type       = "ecs.t5-lc2m1.small" # Use smaller instance type
  image_id            = data.alicloud_images.default.images[0].id

  # Network configuration - create new VPC
  vpc_name           = "complete-example-vpc"
  vpc_cidr_block     = "172.16.0.0/16"
  vswitch_cidr_block = "172.16.1.0/24"
  zone_id            = data.alicloud_zones.default.zones[0].id

  # Security group configuration
  security_group_name        = "complete-example-sg"
  security_group_description = "Security group for complete example"

  # Custom security rules - simplified
  ingress_rules = [
    {
      protocol    = "tcp"
      port_range  = "22/22"
      priority    = 1
      cidr_ip     = "0.0.0.0/0"
      description = "SSH access"
    },
    {
      protocol    = "tcp"
      port_range  = "80/80"
      priority    = 1
      cidr_ip     = "0.0.0.0/0"
      description = "HTTP access"
    }
  ]

  # Authentication
  password = var.instance_password

  # Public IP configuration
  allocate_public_ip       = true
  eip_bandwidth            = 5 # Reduced bandwidth
  eip_internet_charge_type = "PayByTraffic"

  # Storage configuration - simplified
  system_disk_size     = 40
  system_disk_category = "cloud_efficiency"
  system_disk_name     = "complete-example-system-disk"

  # Data disks - reduced to one disk
  data_disks = [
    {
      name                 = "app-data"
      size                 = 20 # Reduced size
      category             = "cloud_efficiency"
      description          = "Application data disk"
      encrypted            = false # Disabled encryption for faster creation
      delete_with_instance = true
    }
  ]

  # Tags
  tags = {
    Environment = "development"
    Project     = "complete-example"
    Owner       = "terraform"
  }
}
