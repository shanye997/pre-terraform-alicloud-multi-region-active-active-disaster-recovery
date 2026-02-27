# Existing Network Example

This example demonstrates how to use the tltcamanidl module with existing network infrastructure:

- Uses existing VPC, VSwitch, and optionally Security Group
- Deploys instances into existing network
- Configurable number of instances
- Uses SSH key pairs for authentication

## Prerequisites

Before running this example, ensure you have:

1. **Existing VPC**: A VPC that matches the `vpc_name_regex` pattern
2. **Existing VSwitch**: At least one VSwitch in the VPC
3. **SSH Key Pair**: An existing key pair for SSH access
4. **Optional Security Group**: If available, matching `security_group_name_regex`

## Usage

1. Create `terraform.tfvars` file:
   ```hcl
   key_pair_name = "my-existing-keypair"
   vpc_name_regex = "^my-production-vpc"
   security_group_name_regex = "^web-servers"
   number_of_instances = 2
   instance_type = "ecs.g6.large"
   allocate_public_ip = true
   eip_bandwidth = 10
   ```

2. Run Terraform:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

## What Gets Created

- ECS instances in existing network infrastructure
- EIPs (if `allocate_public_ip` is true)
- New security group (if no existing one matches the pattern)

## What Gets Reused

- Existing VPC
- Existing VSwitch (first one found in the VPC)
- Existing Security Group (if found matching the pattern)

## Configuration Options

| Variable | Description | Default |
|----------|-------------|---------|
| `vpc_name_regex` | Pattern to match VPC name | `^default-vpc` |
| `security_group_name_regex` | Pattern to match security group | `^default` |
| `key_pair_name` | SSH key pair name | Required |
| `number_of_instances` | Number of instances | `1` |
| `instance_type` | ECS instance type | `ecs.g6.large` |
| `allocate_public_ip` | Create EIPs | `true` |

## Clean Up

```bash
terraform destroy
```

Note: This will only destroy the resources created by Terraform, not the existing network infrastructure.

<!-- BEGIN_TF_DOCS -->
<!-- END_TF_DOCS -->