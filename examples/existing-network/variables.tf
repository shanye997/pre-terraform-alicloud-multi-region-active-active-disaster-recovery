variable "vpc_name_regex" {
  description = "Regex pattern to match existing VPC name"
  type        = string
  default     = "^default-vpc"
}

variable "security_group_name_regex" {
  description = "Regex pattern to match existing security group name"
  type        = string
  default     = "^default"
}

variable "key_pair_name" {
  description = "Name of existing key pair for SSH access"
  type        = string
}

variable "number_of_instances" {
  description = "Number of instances to create"
  type        = number
  default     = 1
}

variable "instance_type" {
  description = "Instance type"
  type        = string
  default     = "ecs.t5-lc2m1.small" # Use smaller instance type
}

variable "allocate_public_ip" {
  description = "Whether to allocate public IP"
  type        = bool
  default     = false # Disable public IP by default to speed up deployment
}

variable "eip_bandwidth" {
  description = "EIP bandwidth in Mbps"
  type        = number
  default     = 5
}

variable "system_disk_size" {
  description = "System disk size in GB"
  type        = number
  default     = 20 # Reduced size
}

variable "system_disk_category" {
  description = "System disk category"
  type        = string
  default     = "cloud_efficiency"
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default = {
    Environment = "test"
    Project     = "existing-network-example"
  }
}