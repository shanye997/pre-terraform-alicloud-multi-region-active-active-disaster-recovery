阿里云 ECS 实例管理 Terraform 模块

================================================ 

# terraform-alicloud-tltcamanidl

[English](https://github.com/alibabacloud-automation/terraform-alicloud-tltcamanidl/blob/main/README.md) | 简体中文

用于在阿里云上创建和管理 ECS 实例及相关网络资源的 Terraform 模块。此模块为部署 ECS 实例提供了全面的解决方案，包括 VPC、交换机、安全组和可选的 EIP 资源。支持灵活配置各种部署场景，包括单实例部署和多实例集群。

## 使用方法

### 基础用法

此模块创建具有完整网络基础设施的 ECS 实例。您可以使用现有的 VPC/交换机/安全组资源，或让模块自动创建新的资源。

```terraform
module "ecs_cluster" {
  source = "alibabacloud-automation/tltcamanidl/alicloud"
  
  # 基本配置
  instance_name = "my-instance"
  password      = "YourSecurePassword123!"
  
  # 网络配置
  vpc_name           = "my-vpc"
  vpc_cidr_block     = "172.16.0.0/16"
  vswitch_cidr_block = "172.16.1.0/24"
  
  # 安全组配置
  security_group_name = "my-sg"
}
```

### 高级用法

```terraform
data "alicloud_images" "ubuntu" {
  most_recent = true
  name_regex  = "^ubuntu_20.*64"
}

module "ecs_cluster" {
  source = "alibabacloud-automation/tltcamanidl/alicloud"
  
  # 实例配置
  number_of_instances = 3
  instance_name      = "web-server"
  instance_type      = "ecs.g6.large"
  
  # 网络配置
  vpc_name           = "web-vpc"
  vpc_cidr_block     = "172.16.0.0/16"
  vswitch_cidr_block = "172.16.1.0/24"
  
  # 安全配置
  security_group_name = "web-sg"
  password           = var.instance_password
  
  # 公网 IP 配置
  allocate_public_ip = true
  eip_bandwidth      = 10
  
  # 存储配置
  system_disk_size     = 100
  system_disk_category = "cloud_essd"
  
  data_disks = [
    {
      name     = "data-disk-1"
      size     = 200
      category = "cloud_essd"
    }
  ]
  
  # 标签
  tags = {
    Environment = "production"
    Project     = "web-application"
  }
}
```

### 使用现有网络资源

```terraform
module "ecs_existing_network" {
  source = "alibabacloud-automation/tltcamanidl/alicloud"
  
  # 使用现有网络资源
  vpc_id            = "vpc-bp1234567890abcdef"
  vswitch_id        = "vsw-bp1234567890abcdef"
  security_group_id = "sg-bp1234567890abcdef"
  
  # 实例配置
  instance_name = "existing-network-instance"
  password      = var.instance_password
}
```

### 使用 SSH 密钥

```terraform
module "ecs_with_key" {
  source = "alibabacloud-automation/tltcamanidl/alicloud"
  
  # 使用 SSH 密钥而不是密码
  instance_name = "key-based-instance"
  key_name      = "my-ssh-key"
  
  # 其他配置...
}
```

## 示例

* [完整示例](https://github.com/alibabacloud-automation/terraform-alicloud-tltcamanidl/tree/main/examples/complete) - 展示所有功能的完整配置
* [简单示例](https://github.com/alibabacloud-automation/terraform-alicloud-tltcamanidl/tree/main/examples/simple) - 最小化配置示例
* [现有网络示例](https://github.com/alibabacloud-automation/terraform-alicloud-tltcamanidl/tree/main/examples/existing-network) - 使用现有网络基础设施

## 快速开始

1. **准备环境**
   ```bash
   # 安装 Terraform
   terraform version
   
   # 配置阿里云凭证
   export ALICLOUD_ACCESS_KEY="your-access-key"
   export ALICLOUD_SECRET_KEY="your-secret-key"
   export ALICLOUD_REGION="cn-hangzhou"
   ```

2. **创建配置文件**
   ```hcl
   # main.tf
   module "my_ecs" {
     source = "alibabacloud-automation/tltcamanidl/alicloud"
     
     instance_name = "my-test-instance"
     password      = "YourSecurePassword123!"
     
     tags = {
       Environment = "test"
       Owner       = "your-name"
     }
   }
   
   # outputs.tf
   output "instance_id" {
     value = module.my_ecs.instance_ids[0]
   }
   
   output "private_ip" {
     value = module.my_ecs.instance_private_ips[0]
   }
   ```

3. **部署资源**
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

4. **清理资源**
   ```bash
   terraform destroy
   ```

## 配置参数说明

### 必需参数

| 参数 | 描述 | 类型 |
|------|------|------|
| `password` 或 `key_name` | 实例访问凭证 | string |

### 重要可选参数

| 参数 | 描述 | 默认值 |
|------|------|--------|
| `number_of_instances` | 实例数量 | 1 |
| `instance_type` | 实例规格 | 自动选择 |
| `allocate_public_ip` | 是否分配公网IP | false |
| `system_disk_size` | 系统盘大小(GB) | 40 |

<!-- BEGIN_TF_DOCS -->
## 要求

| 名称 | 版本 |
|------|------------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 0.13 |
| <a name="requirement_alicloud"></a> [alicloud](#requirement\_alicloud) | >= 1.212.0 |

## 提供者

| 名称 | 版本 |
|------|------------|
| <a name="provider_alicloud"></a> [alicloud](#provider\_alicloud) | >= 1.212.0 |

## 模块

无模块。

## 资源

| 名称 | 类型 |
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

## 输入

| 名称 | 描述 | 类型 | 默认值 | 必需 |
|------|-------------|------|---------|:--------:|
| <a name="input_allocate_public_ip"></a> [allocate\_public\_ip](#input\_allocate\_public\_ip) | 是否为实例分配公网IP地址 | `bool` | `false` | no |
| <a name="input_cpu_core_count"></a> [cpu\_core\_count](#input\_cpu\_core\_count) | 实例类型选择的CPU核心数 | `number` | `2` | no |
| <a name="input_data_disks"></a> [data\_disks](#input\_data\_disks) | 要附加到实例的数据盘列表 | <pre>list(object({<br>    name                        = string<br>    size                        = number<br>    category                    = string<br>    description                 = optional(string, "")<br>    encrypted                   = optional(bool, false)<br>    snapshot_id                 = optional(string, "")<br>    auto_snapshot_policy_id     = optional(string, "")<br>    delete_with_instance        = optional(bool, true)<br>  }))</pre> | `[]` | no |
| <a name="input_egress_rules"></a> [egress\_rules](#input\_egress\_rules) | 安全组的出站规则列表 | <pre>list(object({<br>    protocol    = string<br>    port_range  = string<br>    priority    = number<br>    cidr_ip     = string<br>    description = string<br>  }))</pre> | <pre>[<br>  {<br>    "cidr_ip": "0.0.0.0/0",<br>    "description": "允许所有出站流量",<br>    "port_range": "-1/-1",<br>    "priority": 1,<br>    "protocol": "all"<br>  }<br>]</pre> | no |
| <a name="input_eip_bandwidth"></a> [eip\_bandwidth](#input\_eip\_bandwidth) | EIP的带宽 | `number` | `5` | no |
| <a name="input_eip_internet_charge_type"></a> [eip\_internet\_charge\_type](#input\_eip\_internet\_charge\_type) | EIP的网络计费类型 | `string` | `"PayByTraffic"` | no |
| <a name="input_eip_isp"></a> [eip\_isp](#input\_eip\_isp) | EIP的ISP | `string` | `"BGP"` | no |
| <a name="input_host_name"></a> [host\_name](#input\_host\_name) | 实例的主机名。如果未指定，将使用instance_name | `string` | `""` | no |
| <a name="input_image_id"></a> [image\_id](#input\_image\_id) | 实例的镜像ID。如果未指定，将使用最新的Ubuntu镜像 | `string` | `""` | no |
| <a name="input_image_name_regex"></a> [image\_name\_regex](#input\_image\_name\_regex) | 镜像名称选择的正则表达式模式 | `string` | `"^ubuntu_20.*64"` | no |
| <a name="input_ingress_rules"></a> [ingress\_rules](#input\_ingress\_rules) | 安全组的入站规则列表 | <pre>list(object({<br>    protocol    = string<br>    port_range  = string<br>    priority    = number<br>    cidr_ip     = string<br>    description = string<br>  }))</pre> | <pre>[<br>  {<br>    "cidr_ip": "0.0.0.0/0",<br>    "description": "SSH访问",<br>    "port_range": "22/22",<br>    "priority": 1,<br>    "protocol": "tcp"<br>  },<br>  {<br>    "cidr_ip": "0.0.0.0/0",<br>    "description": "HTTP访问",<br>    "port_range": "80/80",<br>    "priority": 1,<br>    "protocol": "tcp"<br>  },<br>  {<br>    "cidr_ip": "0.0.0.0/0",<br>    "description": "HTTPS访问",<br>    "port_range": "443/443",<br>    "priority": 1,<br>    "protocol": "tcp"<br>  }<br>]</pre> | no |
| <a name="input_instance_charge_type"></a> [instance\_charge\_type](#input\_instance\_charge\_type) | 实例计费类型 | `string` | `"PostPaid"` | no |
| <a name="input_instance_name"></a> [instance\_name](#input\_instance\_name) | 实例的名称前缀 | `string` | `"terraform-instance"` | no |
| <a name="input_instance_type"></a> [instance\_type](#input\_instance\_type) | ECS实例的实例类型 | `string` | `""` | no |
| <a name="input_internet_charge_type"></a> [internet\_charge\_type](#input\_internet\_charge\_type) | 实例的网络计费类型 | `string` | `"PayByTraffic"` | no |
| <a name="input_internet_max_bandwidth_out"></a> [internet\_max\_bandwidth\_out](#input\_internet\_max\_bandwidth\_out) | 实例的最大出站带宽 | `number` | `0` | no |
| <a name="input_key_name"></a> [key\_name](#input\_key\_name) | 实例的密钥对名称。必须指定password或key_name之一 | `string` | `""` | no |
| <a name="input_memory_size"></a> [memory\_size](#input\_memory\_size) | 实例类型选择的内存大小(GB) | `number` | `4` | no |
| <a name="input_number_of_instances"></a> [number\_of\_instances](#input\_number\_of\_instances) | 要创建的实例数量 | `number` | `1` | no |
| <a name="input_password"></a> [password](#input\_password) | 实例的密码。必须指定password或key_name之一 | `string` | `""` | no |
| <a name="input_security_group_description"></a> [security\_group\_description](#input\_security\_group\_description) | 安全组的描述 | `string` | `"由Terraform创建的安全组"` | no |
| <a name="input_security_group_id"></a> [security\_group\_id](#input\_security\_group\_id) | 安全组的ID。如果未指定，将创建新的安全组 | `string` | `""` | no |
| <a name="input_security_group_name"></a> [security\_group\_name](#input\_security\_group\_name) | 要创建的安全组名称 | `string` | `"terraform-security-group"` | no |
| <a name="input_system_disk_category"></a> [system\_disk\_category](#input\_system\_disk\_category) | 系统盘的类别 | `string` | `"cloud_efficiency"` | no |
| <a name="input_system_disk_name"></a> [system\_disk\_name](#input\_system\_disk\_name) | 系统盘的名称 | `string` | `"terraform-system-disk"` | no |
| <a name="input_system_disk_size"></a> [system\_disk\_size](#input\_system\_disk\_size) | 系统盘的大小(GB) | `number` | `40` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | 分配给资源的标签映射 | `map(string)` | <pre>{<br>  "Module": "tltcamanidl",<br>  "Terraform": "true"<br>}</pre> | no |
| <a name="input_user_data"></a> [user\_data](#input\_user\_data) | 实例初始化的用户数据脚本 | `string` | `""` | no |
| <a name="input_vpc_cidr_block"></a> [vpc\_cidr\_block](#input\_vpc\_cidr\_block) | VPC的CIDR块 | `string` | `"172.16.0.0/16"` | no |
| <a name="input_vpc_id"></a> [vpc\_id](#input\_vpc\_id) | VPC的ID。如果未指定，将创建新的VPC | `string` | `""` | no |
| <a name="input_vpc_name"></a> [vpc\_name](#input\_vpc\_name) | 要创建的VPC名称 | `string` | `"terraform-vpc"` | no |
| <a name="input_vswitch_cidr_block"></a> [vswitch\_cidr\_block](#input\_vswitch\_cidr\_block) | 交换机的CIDR块 | `string` | `"172.16.0.0/24"` | no |
| <a name="input_vswitch_id"></a> [vswitch\_id](#input\_vswitch\_id) | 交换机的ID。如果未指定，将创建新的交换机 | `string` | `""` | no |

## 输出

| 名称 | 描述 |
|------|-------------|
| <a name="output_availability_zone"></a> [availability\_zone](#output\_availability\_zone) | 创建资源的可用区 |
| <a name="output_eip_addresses"></a> [eip\_addresses](#output\_eip\_addresses) | EIP地址列表 |
| <a name="output_eip_ids"></a> [eip\_ids](#output\_eip\_ids) | EIP分配ID列表 |
| <a name="output_image_id"></a> [image\_id](#output\_image\_id) | 实例使用的镜像ID |
| <a name="output_image_name"></a> [image\_name](#output\_image\_name) | 实例使用的镜像名称 |
| <a name="output_instance_ids"></a> [instance\_ids](#output\_instance\_ids) | 实例ID列表 |
| <a name="output_instance_names"></a> [instance\_names](#output\_instance\_names) | 实例名称列表 |
| <a name="output_instance_private_ips"></a> [instance\_private\_ips](#output\_instance\_private\_ips) | 分配给实例的私有IP地址列表 |
| <a name="output_instance_public_ips"></a> [instance\_public\_ips](#output\_instance\_public\_ips) | 分配给实例的公共IP地址列表 |
| <a name="output_instance_status"></a> [instance\_status](#output\_instance\_status) | 实例状态列表 |
| <a name="output_instance_type"></a> [instance\_type](#output\_instance\_type) | 实例使用的实例类型 |
| <a name="output_number_of_eips"></a> [number\_of\_eips](#output\_number\_of\_eips) | 创建的EIP数量 |
| <a name="output_number_of_instances"></a> [number\_of\_instances](#output\_number\_of\_instances) | 创建的实例数量 |
| <a name="output_security_group_id"></a> [security\_group\_id](#output\_security\_group\_id) | 安全组的ID |
| <a name="output_security_group_name"></a> [security\_group\_name](#output\_security\_group\_name) | 安全组的名称 |
| <a name="output_tags"></a> [tags](#output\_tags) | 应用于资源的标签 |
| <a name="output_vpc_cidr_block"></a> [vpc\_cidr\_block](#output\_vpc\_cidr\_block) | VPC的CIDR块 |
| <a name="output_vpc_id"></a> [vpc\_id](#output\_vpc\_id) | VPC的ID |
| <a name="output_vswitch_cidr_block"></a> [vswitch\_cidr\_block](#output\_vswitch\_cidr\_block) | 交换机的CIDR块 |
| <a name="output_vswitch_id"></a> [vswitch\_id](#output\_vswitch\_id) | 交换机的ID |
<!-- END_TF_DOCS -->

## 提交问题

如果您在使用此模块时遇到任何问题，请提交
[provider issue](https://github.com/aliyun/terraform-provider-alicloud/issues/new) 让我们知道。

**注意：** 不建议在此仓库中提交问题。

## 作者

由阿里云 Terraform 团队创建和维护(terraform@alibabacloud.com)。

## 许可证

MIT 许可证。详细信息请参见 LICENSE。

## 参考

* [Terraform-Provider-Alicloud Github](https://github.com/aliyun/terraform-provider-alicloud)
* [Terraform-Provider-Alicloud Release](https://releases.hashicorp.com/terraform-provider-alicloud/)
* [Terraform-Provider-Alicloud Docs](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs)