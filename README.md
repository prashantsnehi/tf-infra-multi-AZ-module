# tf-infra-multi-AZ-module
Create AWS infra in multi AZ using module
## Overview

This Terraform module provisions a multi-availability zone (AZ) AWS infrastructure with automatic failover and high availability support.

## Features

- Multi-AZ deployment across AWS regions
- Modular and reusable Terraform code
- Auto-scaling and load balancing
- VPC with public and private subnets
- RDS database with multi-AZ support

## Prerequisites

- Terraform >= 1.0
- AWS CLI configured with valid credentials
- AWS account with appropriate permissions

## Usage

```hcl
module "multi_az_infra" {
    source = "./modules/infra"
    
    environment = "prod"
    region      = "us-east-1"
    az_count    = 2
}
```

## Inputs

| Name | Description | Type |
|------|-------------|------|
| environment | Environment name | string |
| region | AWS region | string |
| az_count | Number of availability zones | number |

## Outputs

| Name | Description |
|------|-------------|
| vpc_id | VPC identifier |
| load_balancer_dns | Load balancer DNS name |

## Contributing

Pull requests welcome. For major changes, open an issue first.

## License

MIT

