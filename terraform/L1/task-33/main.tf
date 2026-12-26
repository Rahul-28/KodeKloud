#Initial Infra

resource "aws_vpc" "this" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name        = "datacenter-vpc"
  }
}

bob@iac-server ~/terraform via 💠 default ➜  aws ec2 describe-vpcs
{
    "Vpcs": [
        {
            "OwnerId": "000000000000",
            "InstanceTenancy": "default",
            "Ipv6CidrBlockAssociationSet": [],
            "CidrBlockAssociationSet": [
                {
                    "AssociationId": "vpc-cidr-assoc-f05e55296591510fa",
                    "CidrBlock": "172.31.0.0/16",
                    "CidrBlockState": {
                        "State": "associated"
                    }
                }
            ],
            "IsDefault": true,
            "Tags": [],
            "VpcId": "vpc-b86bc5cd10583b4e1",
            "State": "available",
            "CidrBlock": "172.31.0.0/16",
            "DhcpOptionsId": "default"
        },
        {
            "OwnerId": "000000000000",
            "InstanceTenancy": "default",
            "Ipv6CidrBlockAssociationSet": [],
            "CidrBlockAssociationSet": [
                {
                    "AssociationId": "vpc-cidr-assoc-b46f21b1e134b404d",
                    "CidrBlock": "10.0.0.0/16",
                    "CidrBlockState": {
                        "State": "associated"
                    }
                }
            ],
            "IsDefault": false,
            "Tags": [
                {
                    "Key": "Name",
                    "Value": "datacenter-vpc"
                }
            ],
            "VpcId": "vpc-e0a0303697e7b9a97",
            "State": "available",
            "CidrBlock": "10.0.0.0/16",
            "DhcpOptionsId": "default"
        }
    ]
}

# After Deleting Resource

bob@iac-server ~/terraform via 💠 default ➜  terraform destroy -auto-approve

aws_vpc.this: Refreshing state... [id=vpc-e0a0303697e7b9a97]

Terraform used the selected providers to generate the following
execution plan. Resource actions are indicated with the following
symbols:
  - destroy

Terraform will perform the following actions:

  # aws_vpc.this will be destroyed
  - resource "aws_vpc" "this" {
      - arn                                  = "arn:aws:ec2:us-east-1:000000000000:vpc/vpc-e0a0303697e7b9a97" -> null
      - assign_generated_ipv6_cidr_block     = false -> null
      - cidr_block                           = "10.0.0.0/16" -> null
      - default_network_acl_id               = "acl-455d652622712cb43" -> null
      - default_route_table_id               = "rtb-52dfb737161cc3394" -> null
      - default_security_group_id            = "sg-9de141feaf2ce4b4d" -> null
      - dhcp_options_id                      = "default" -> null
      - enable_dns_hostnames                 = false -> null
      - enable_dns_support                   = true -> null
      - enable_network_address_usage_metrics = false -> null
      - id                                   = "vpc-e0a0303697e7b9a97" -> null
      - instance_tenancy                     = "default" -> null
      - ipv6_netmask_length                  = 0 -> null
      - main_route_table_id                  = "rtb-52dfb737161cc3394" -> null
      - owner_id                             = "000000000000" -> null
      - tags                                 = {
          - "Name" = "datacenter-vpc"
        } -> null
      - tags_all                             = {
          - "Name" = "datacenter-vpc"
        } -> null
        # (4 unchanged attributes hidden)
    }

Plan: 0 to add, 0 to change, 1 to destroy.
aws_vpc.this: Destroying... [id=vpc-e0a0303697e7b9a97]
aws_vpc.this: Destruction complete after 0s

Destroy complete! Resources: 1 destroyed.


bob@iac-server ~/terraform via 💠 default ➜  aws ec2 describe-vpcs
{
    "Vpcs": [
        {
            "OwnerId": "000000000000",
            "InstanceTenancy": "default",
            "Ipv6CidrBlockAssociationSet": [],
            "CidrBlockAssociationSet": [
                {
                    "AssociationId": "vpc-cidr-assoc-f05e55296591510fa",
                    "CidrBlock": "172.31.0.0/16",
                    "CidrBlockState": {
                        "State": "associated"
                    }
                }
            ],
            "IsDefault": true,
            "Tags": [],
            "VpcId": "vpc-b86bc5cd10583b4e1",
            "State": "available",
            "CidrBlock": "172.31.0.0/16",
            "DhcpOptionsId": "default"
        }
    ]
}