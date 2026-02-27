# Complete Example

This example demonstrates a comprehensive deployment using the tltcamanidl module with:

- Multiple ECS instances (2 instances)
- Custom VPC and VSwitch
- Custom security group with multiple rules
- EIP allocation for public access
- Multiple data disks with different configurations
- Custom user data for instance initialization
- Comprehensive tagging strategy

## Features Demonstrated

- **Network Infrastructure**: Creates new VPC, VSwitch, and Security Group
- **Instance Configuration**: Deploys 2 ECS instances with custom specifications
- **Storage**: System disk and multiple data disks with different categories
- **Security**: Custom security group rules for web services and database access
- **Public Access**: EIP allocation with custom bandwidth
- **Initialization**: User data script for automated setup with Docker and Nginx

## Usage

1. Copy `terraform.tfvars.example` to `terraform.tfvars`
2. Set the required variables:
   ```hcl
   instance_password = "your-secure-password"
   ```
3. Run Terraform:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

## What Gets Created

- 1 VPC with CIDR 172.16.0.0/16
- 1 VSwitch with CIDR 172.16.1.0/24
- 1 Security Group with web and database rules
- 2 ECS instances (ecs.g6.large)
- 2 EIPs for public access
- 4 Data disks (2 per instance)
- Automated web service setup via user data

## Accessing the Instances

After deployment, you can:

1. SSH to instances using their public IPs and the configured password
2. Access the web service on port 80 of each public IP
3. View the initialization logs at `/var/log/app/init.log`

## Clean Up

```bash
terraform destroy
```

<!-- BEGIN_TF_DOCS -->
<!-- END_TF_DOCS -->