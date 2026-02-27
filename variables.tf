# Instance configuration variables
variable "number_of_instances" {
  description = "Number of instances to create"
  type        = number
  default     = 1
}

variable "instance_name" {
  description = "Name prefix for the instances"
  type        = string
  default     = "terraform-instance"
}

variable "instance_type" {
  description = "Instance type for the ECS instances"
  type        = string
}

variable "image_id" {
  description = "Image ID for the instances"
  type        = string
}

variable "instance_charge_type" {
  description = "Instance charge type"
  type        = string
  default     = "PostPaid"
}

variable "password" {
  description = "Password for the instance. Either password or key_name must be specified"
  type        = string
  default     = ""
  sensitive   = true
}

variable "key_name" {
  description = "Key pair name for the instance. Either password or key_name must be specified"
  type        = string
  default     = ""
  sensitive   = true
}

variable "user_data" {
  description = "User data script for instance initialization"
  type        = string
  default     = ""
}

variable "host_name" {
  description = "Host name for the instance. If not specified, instance_name will be used"
  type        = string
  default     = ""
}

variable "internet_max_bandwidth_out" {
  description = "Maximum outbound bandwidth for the instance"
  type        = number
  default     = 0
}

variable "internet_charge_type" {
  description = "Internet charge type for the instance"
  type        = string
  default     = "PayByTraffic"
}

# Network configuration variables
variable "vpc_id" {
  description = "ID of the VPC. If not specified, a new VPC will be created"
  type        = string
  default     = ""
}

variable "vpc_name" {
  description = "Name of the VPC to create"
  type        = string
  default     = "terraform-vpc"
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "172.16.0.0/16"
}

variable "vswitch_id" {
  description = "ID of the VSwitch. If not specified, a new VSwitch will be created"
  type        = string
  default     = ""
}

variable "vswitch_cidr_block" {
  description = "CIDR block for the VSwitch"
  type        = string
  default     = "172.16.0.0/24"
}

variable "zone_id" {
  description = "Availability zone ID for the VSwitch and ECS instances"
  type        = string
}

# Security group configuration variables
variable "security_group_id" {
  description = "ID of the security group. If not specified, a new security group will be created"
  type        = string
  default     = ""
}

variable "security_group_name" {
  description = "Name of the security group to create"
  type        = string
  default     = "terraform-security-group"
}

variable "security_group_description" {
  description = "Description of the security group"
  type        = string
  default     = "Security group created by Terraform"
}

variable "ingress_rules" {
  description = "List of ingress rules for the security group"
  type = list(object({
    protocol    = string
    port_range  = string
    priority    = number
    cidr_ip     = string
    description = string
  }))
  default = [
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
    },
    {
      protocol    = "tcp"
      port_range  = "443/443"
      priority    = 1
      cidr_ip     = "0.0.0.0/0"
      description = "HTTPS access"
    }
  ]
}

variable "egress_rules" {
  description = "List of egress rules for the security group"
  type = list(object({
    protocol    = string
    port_range  = string
    priority    = number
    cidr_ip     = string
    description = string
  }))
  default = [
    {
      protocol    = "all"
      port_range  = "-1/-1"
      priority    = 1
      cidr_ip     = "0.0.0.0/0"
      description = "Allow all outbound traffic"
    }
  ]
}

# Disk configuration variables
variable "system_disk_category" {
  description = "Category of the system disk"
  type        = string
  default     = "cloud_efficiency"
}

variable "system_disk_size" {
  description = "Size of the system disk in GB"
  type        = number
  default     = 40
}

variable "system_disk_name" {
  description = "Name of the system disk"
  type        = string
  default     = "terraform-system-disk"
}

variable "data_disks" {
  description = "List of data disks to attach to the instance"
  type = list(object({
    name                    = string
    size                    = number
    category                = string
    description             = optional(string, "")
    encrypted               = optional(bool, false)
    snapshot_id             = optional(string, "")
    auto_snapshot_policy_id = optional(string, "")
    delete_with_instance    = optional(bool, true)
  }))
  default = []
}

# EIP configuration variables
variable "allocate_public_ip" {
  description = "Whether to allocate public IP addresses for the instances"
  type        = bool
  default     = false
}

variable "eip_isp" {
  description = "ISP for the EIP"
  type        = string
  default     = "BGP"
}

variable "eip_internet_charge_type" {
  description = "Internet charge type for EIP"
  type        = string
  default     = "PayByTraffic"
}

variable "eip_bandwidth" {
  description = "Bandwidth for EIP"
  type        = number
  default     = 5
}

# Tags
variable "tags" {
  description = "A map of tags to assign to the resources"
  type        = map(string)
  default = {
    "Terraform" = "true"
    "Module"    = "terraform-alicloud-multi-region-active-active-disaster-recovery"
  }
}
