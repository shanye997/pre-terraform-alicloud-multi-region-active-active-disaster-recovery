variable "instance_password" {
  description = "Password for ECS instances"
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.instance_password) >= 8
    error_message = "Password must be at least 8 characters long."
  }
}