# Simple Example

This example demonstrates the most basic usage of the tltcamanidl module:

- Single ECS instance
- Default network configuration (new VPC, VSwitch, Security Group)
- No public IP
- Basic storage configuration
- Minimal required variables

## Usage

1. Set the instance password:
   ```bash
   export TF_VAR_instance_password="your-secure-password"
   ```

2. Run Terraform:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

## What Gets Created

- 1 VPC with default CIDR (172.16.0.0/16)
- 1 VSwitch with default CIDR (172.16.0.0/24)
- 1 Security Group with default rules (SSH, HTTP, HTTPS)
- 1 ECS instance (ecs.t5-lc1m1.small)
- 1 System disk (40GB, cloud_efficiency)

## Accessing the Instance

The instance will only have a private IP. You can access it through:
- VPN connection to the VPC
- Jump server in the same VPC
- Alibaba Cloud console

## Clean Up

```bash
terraform destroy
```

<!-- BEGIN_TF_DOCS -->
<!-- END_TF_DOCS -->