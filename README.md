Alicloud ECS Instance Management Terraform Module

================================================ 

# terraform-alicloud-tltcamanidl

English | [简体中文](https://github.com/alibabacloud-automation/terraform-alicloud-tltcamanidl/blob/main/README-CN.md)

Terraform module which creates and manages ECS instances with associated network resources on Alibaba Cloud. This module provides a comprehensive solution for deploying ECS instances with VPC, VSwitch, Security Groups, and optional EIP resources. It supports flexible configuration for various deployment scenarios including single instance deployment and multi-instance clusters.

## Usage

This module creates ECS instances with complete network infrastructure. You can use existing VPC/VSwitch/Security Group resources or let the module create new ones automatically.

```terraform
data "alicloud_images" "ubuntu" {
  most_recent = true
  name_regex  = "^ubuntu_20.*64"
}

module "ecs_cluster" {
  source = "alibabacloud-automation/tltcamanidl/alicloud"
  
  # Instance configuration
  number_of_instances = 3
  instance_name      = "web-server"
  instance_type      = "ecs.g6.large"
  
  # Network configuration
  vpc_name           = "web-vpc"
  vpc_cidr_block     = "172.16.0.0/16"
  vswitch_cidr_block = "172.16.1.0/24"
  
  # Security configuration
  security_group_name = "web-sg"
  password           = var.instance_password
  
  # Public IP configuration
  allocate_public_ip = true
  eip_bandwidth      = 10
  
  # Storage configuration
  system_disk_size     = 100
  system_disk_category = "cloud_essd"
  
  data_disks = [
    {
      name     = "data-disk-1"
      size     = 200
      category = "cloud_essd"
    }
  ]
  
  # Tags
  tags = {
    Environment = "production"
    Project     = "web-application"
  }
}
```

## Examples

* [Complete Example](https://github.com/alibabacloud-automation/terraform-alicloud-tltcamanidl/tree/main/examples/complete)
* [Simple Example](https://github.com/alibabacloud-automation/terraform-alicloud-tltcamanidl/tree/main/examples/simple)
* [Existing Network Example](https://github.com/alibabacloud-automation/terraform-alicloud-tltcamanidl/tree/main/examples/existing-network)

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 0.13 |
| <a name="requirement_alicloud"></a> [alicloud](#requirement\_alicloud) | >= 1.212.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_alicloud"></a> [alicloud](#provider\_alicloud) | >= 1.212.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [alicloud_eip_address.default](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/resources/eip_address) | resource |
| [alicloud_eip_association.default](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/resources/eip_association) | resource |
| [alicloud_instance.default](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/resources/instance) | resource |
| [alicloud_security_group.default](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/resources/security_group) | resource |
| [alicloud_security_group_rule.egress](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/resources/security_group_rule) | resource |
| [alicloud_security_group_rule.ingress](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/resources/security_group_rule) | resource |
| [alicloud_vpc.default](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/resources/vpc) | resource |
| [alicloud_vswitch.default](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/resources/vswitch) | resource |
| [alicloud_images.default](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/data-sources/images) | data source |
| [alicloud_instance_types.default](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/data-sources/instance_types) | data source |
| [alicloud_zones.default](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/data-sources/zones) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_allocate_public_ip"></a> [allocate\_public\_ip](#input\_allocate\_public\_ip) | Whether to allocate public IP addresses for the instances | `bool` | `false` | no |
| <a name="input_cpu_core_count"></a> [cpu\_core\_count](#input\_cpu\_core\_count) | CPU core count for instance type selection | `number` | `2` | no |
| <a name="input_data_disks"></a> [data\_disks](#input\_data\_disks) | List of data disks to attach to the instance | <pre>list(object({<br>    name                        = string<br>    size                        = number<br>    category                    = string<br>    description                 = optional(string, "")<br>    encrypted                   = optional(bool, false)<br>    snapshot_id                 = optional(string, "")<br>    auto_snapshot_policy_id     = optional(string, "")<br>    delete_with_instance        = optional(bool, true)<br>  }))</pre> | `[]` | no |
| <a name="input_egress_rules"></a> [egress\_rules](#input\_egress\_rules) | List of egress rules for the security group | <pre>list(object({<br>    protocol    = string<br>    port_range  = string<br>    priority    = number<br>    cidr_ip     = string<br>    description = string<br>  }))</pre> | <pre>[<br>  {<br>    "cidr_ip": "0.0.0.0/0",<br>    "description": "Allow all outbound traffic",<br>    "port_range": "-1/-1",<br>    "priority": 1,<br>    "protocol": "all"<br>  }<br>]</pre> | no |
| <a name="input_eip_bandwidth"></a> [eip\_bandwidth](#input\_eip\_bandwidth) | Bandwidth for EIP | `number` | `5` | no |
| <a name="input_eip_internet_charge_type"></a> [eip\_internet\_charge\_type](#input\_eip\_internet\_charge\_type) | Internet charge type for EIP | `string` | `"PayByTraffic"` | no |
| <a name="input_eip_isp"></a> [eip\_isp](#input\_eip\_isp) | ISP for the EIP | `string` | `"BGP"` | no |
| <a name="input_host_name"></a> [host\_name](#input\_host\_name) | Host name for the instance. If not specified, instance\_name will be used | `string` | `""` | no |
| <a name="input_image_id"></a> [image\_id](#input\_image\_id) | Image ID for the instances. If not specified, the latest Ubuntu image will be used | `string` | `""` | no |
| <a name="input_image_name_regex"></a> [image\_name\_regex](#input\_image\_name\_regex) | Regex pattern for image name selection | `string` | `"^ubuntu_20.*64"` | no |
| <a name="input_ingress_rules"></a> [ingress\_rules](#input\_ingress\_rules) | List of ingress rules for the security group | <pre>list(object({<br>    protocol    = string<br>    port_range  = string<br>    priority    = number<br>    cidr_ip     = string<br>    description = string<br>  }))</pre> | <pre>[<br>  {<br>    "cidr_ip": "0.0.0.0/0",<br>    "description": "SSH access",<br>    "port_range": "22/22",<br>    "priority": 1,<br>    "protocol": "tcp"<br>  },<br>  {<br>    "cidr_ip": "0.0.0.0/0",<br>    "description": "HTTP access",<br>    "port_range": "80/80",<br>    "priority": 1,<br>    "protocol": "tcp"<br>  },<br>  {<br>    "cidr_ip": "0.0.0.0/0",<br>    "description": "HTTPS access",<br>    "port_range": "443/443",<br>    "priority": 1,<br>    "protocol": "tcp"<br>  }<br>]</pre> | no |
| <a name="input_instance_charge_type"></a> [instance\_charge\_type](#input\_instance\_charge\_type) | Instance charge type | `string` | `"PostPaid"` | no |
| <a name="input_instance_name"></a> [instance\_name](#input\_instance\_name) | Name prefix for the instances | `string` | `"terraform-instance"` | no |
| <a name="input_instance_type"></a> [instance\_type](#input\_instance\_type) | Instance type for the ECS instances | `string` | `""` | no |
| <a name="input_internet_charge_type"></a> [internet\_charge\_type](#input\_internet\_charge\_type) | Internet charge type for the instance | `string` | `"PayByTraffic"` | no |
| <a name="input_internet_max_bandwidth_out"></a> [internet\_max\_bandwidth\_out](#input\_internet\_max\_bandwidth\_out) | Maximum outbound bandwidth for the instance | `number` | `0` | no |
| <a name="input_key_name"></a> [key\_name](#input\_key\_name) | Key pair name for the instance. Either password or key\_name must be specified | `string` | `""` | no |
| <a name="input_memory_size"></a> [memory\_size](#input\_memory\_size) | Memory size (GB) for instance type selection | `number` | `4` | no |
| <a name="input_number_of_instances"></a> [number\_of\_instances](#input\_number\_of\_instances) | Number of instances to create | `number` | `1` | no |
| <a name="input_password"></a> [password](#input\_password) | Password for the instance. Either password or key\_name must be specified | `string` | `""` | no |
| <a name="input_security_group_description"></a> [security\_group\_description](#input\_security\_group\_description) | Description of the security group | `string` | `"Security group created by Terraform"` | no |
| <a name="input_security_group_id"></a> [security\_group\_id](#input\_security\_group\_id) | ID of the security group. If not specified, a new security group will be created | `string` | `""` | no |
| <a name="input_security_group_name"></a> [security\_group\_name](#input\_security\_group\_name) | Name of the security group to create | `string` | `"terraform-security-group"` | no |
| <a name="input_system_disk_category"></a> [system\_disk\_category](#input\_system\_disk\_category) | Category of the system disk | `string` | `"cloud_efficiency"` | no |
| <a name="input_system_disk_name"></a> [system\_disk\_name](#input\_system\_disk\_name) | Name of the system disk | `string` | `"terraform-system-disk"` | no |
| <a name="input_system_disk_size"></a> [system\_disk\_size](#input\_system\_disk\_size) | Size of the system disk in GB | `number` | `40` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | A map of tags to assign to the resources | `map(string)` | <pre>{<br>  "Module": "tltcamanidl",<br>  "Terraform": "true"<br>}</pre> | no |
| <a name="input_user_data"></a> [user\_data](#input\_user\_data) | User data script for instance initialization | `string` | `""` | no |
| <a name="input_vpc_cidr_block"></a> [vpc\_cidr\_block](#input\_vpc\_cidr\_block) | CIDR block for the VPC | `string` | `"172.16.0.0/16"` | no |
| <a name="input_vpc_id"></a> [vpc\_id](#input\_vpc\_id) | ID of the VPC. If not specified, a new VPC will be created | `string` | `""` | no |
| <a name="input_vpc_name"></a> [vpc\_name](#input\_vpc\_name) | Name of the VPC to create | `string` | `"terraform-vpc"` | no |
| <a name="input_vswitch_cidr_block"></a> [vswitch\_cidr\_block](#input\_vswitch\_cidr\_block) | CIDR block for the VSwitch | `string` | `"172.16.0.0/24"` | no |
| <a name="input_vswitch_id"></a> [vswitch\_id](#input\_vswitch\_id) | ID of the VSwitch. If not specified, a new VSwitch will be created | `string` | `""` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_availability_zone"></a> [availability\_zone](#output\_availability\_zone) | Availability zone where resources are created |
| <a name="output_eip_addresses"></a> [eip\_addresses](#output\_eip\_addresses) | List of EIP addresses |
| <a name="output_eip_ids"></a> [eip\_ids](#output\_eip\_ids) | List of EIP allocation IDs |
| <a name="output_image_id"></a> [image\_id](#output\_image\_id) | ID of the image used for instances |
| <a name="output_image_name"></a> [image\_name](#output\_image\_name) | Name of the image used for instances |
| <a name="output_instance_ids"></a> [instance\_ids](#output\_instance\_ids) | List of instance IDs |
| <a name="output_instance_names"></a> [instance\_names](#output\_instance\_names) | List of instance names |
| <a name="output_instance_private_ips"></a> [instance\_private\_ips](#output\_instance\_private\_ips) | List of private IP addresses assigned to the instances |
| <a name="output_instance_public_ips"></a> [instance\_public\_ips](#output\_instance\_public\_ips) | List of public IP addresses assigned to the instances |
| <a name="output_instance_status"></a> [instance\_status](#output\_instance\_status) | List of instance status |
| <a name="output_instance_type"></a> [instance\_type](#output\_instance\_type) | Instance type used for instances |
| <a name="output_number_of_eips"></a> [number\_of\_eips](#output\_number\_of\_eips) | Number of EIPs created |
| <a name="output_number_of_instances"></a> [number\_of\_instances](#output\_number\_of\_instances) | Number of instances created |
| <a name="output_security_group_id"></a> [security\_group\_id](#output\_security\_group\_id) | ID of the security group |
| <a name="output_security_group_name"></a> [security\_group\_name](#output\_security\_group\_name) | Name of the security group |
| <a name="output_tags"></a> [tags](#output\_tags) | Tags applied to resources |
| <a name="output_vpc_cidr_block"></a> [vpc\_cidr\_block](#output\_vpc\_cidr\_block) | CIDR block of the VPC |
| <a name="output_vpc_id"></a> [vpc\_id](#output\_vpc\_id) | ID of the VPC |
| <a name="output_vswitch_cidr_block"></a> [vswitch\_cidr\_block](#output\_vswitch\_cidr\_block) | CIDR block of the VSwitch |
| <a name="output_vswitch_id"></a> [vswitch\_id](#output\_vswitch\_id) | ID of the VSwitch |
<!-- END_TF_DOCS -->

## Submit Issues

If you have any problems when using this module, please opening
a [provider issue](https://github.com/aliyun/terraform-provider-alicloud/issues/new) and let us know.

**Note:** There does not recommend opening an issue on this repo.

## Authors

Created and maintained by Alibaba Cloud Terraform Team(terraform@alibabacloud.com).

## License

MIT Licensed. See LICENSE for full details.

## Reference

* [Terraform-Provider-Alicloud Github](https://github.com/aliyun/terraform-provider-alicloud)
* [Terraform-Provider-Alicloud Release](https://releases.hashicorp.com/terraform-provider-alicloud/)
* [Terraform-Provider-Alicloud Docs](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs)