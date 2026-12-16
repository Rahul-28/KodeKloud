Initial infra
# Provision EC2 instance
resource "aws_instance" "ec2" {
  ami           = "ami-0c101f26f147fa7fd"
  instance_type = "t2.micro"
  subnet_id     = "subnet-56b0f3317e6113f18"
  vpc_security_group_ids = [
    "sg-f25ae3a74272ee0b5"
  ]

  tags = {
    Name = "xfusion-ec2"
  }
}

# Provision Elastic IP
resource "aws_eip" "ec2_eip" {
  tags = {
    Name = "xfusion-ec2-eip"
  }
}


bob@iac-server ~/terraform via 💠 default ➜  aws ec2 describe-instances
{
    "Reservations": [
        {
            "ReservationId": "r-f7099109099ffbcc8",
            "OwnerId": "000000000000",
            "Groups": [],
            "Instances": [
                {
                    "Architecture": "x86_64",
                    "BlockDeviceMappings": [
                        {
                            "DeviceName": "/dev/sda1",
                            "Ebs": {
                                "AttachTime": "2026-12-16T15:05:08Z",
                                "DeleteOnTermination": true,
                                "Status": "in-use",
                                "VolumeId": "vol-b65befd5e6a4a5ae2"
                            }
                        }
                    ],
                    "ClientToken": "ABCDE0000000000003",
                    "EbsOptimized": false,
                    "Hypervisor": "xen",
                    "NetworkInterfaces": [
                        {
                            "Association": {
                                "IpOwnerId": "000000000000",
                                "PublicIp": "54.214.230.95"
                            },
                            "Attachment": {
                                "AttachTime": "2015-01-01T00:00:00Z",
                                "AttachmentId": "eni-attach-7a8db6e5d59662aed",
                                "DeleteOnTermination": true,
                                "DeviceIndex": 0,
                                "Status": "attached"
                            },
                            "Description": "Primary network interface",
                            "Groups": [
                                {
                                    "GroupId": "sg-f25ae3a74272ee0b5",
                                    "GroupName": "default"
                                }
                            ],
                            "MacAddress": "1b:2b:3c:4d:5e:6f",
                            "NetworkInterfaceId": "eni-788615d578b695635",
                            "OwnerId": "000000000000",
                            "PrivateIpAddress": "172.31.0.4",
                            "PrivateIpAddresses": [
                                {
                                    "Association": {
                                        "IpOwnerId": "000000000000",
                                        "PublicIp": "54.214.230.95"
                                    },
                                    "Primary": true,
                                    "PrivateIpAddress": "172.31.0.4"
                                }
                            ],
                            "SourceDestCheck": true,
                            "Status": "in-use",
                            "SubnetId": "subnet-56b0f3317e6113f18",
                            "VpcId": "vpc-9adce57fac3f34a57"
                        }
                    ],
                    "RootDeviceName": "/dev/sda1",
                    "RootDeviceType": "ebs",
                    "SecurityGroups": [
                        {
                            "GroupId": "sg-f25ae3a74272ee0b5",
                            "GroupName": "default"
                        }
                    ],
                    "SourceDestCheck": true,
                    "StateReason": {
                        "Code": "",
                        "Message": ""
                    },
                    "Tags": [
                        {
                            "Key": "Name",
                            "Value": "xfusion-ec2"
                        }
                    ],
                    "VirtualizationType": "paravirtual",
                    "HibernationOptions": {
                        "Configured": false
                    },
                    "MetadataOptions": {
                        "HttpTokens": "optional",
                        "HttpPutResponseHopLimit": 1,
                        "HttpEndpoint": "enabled",
                        "HttpProtocolIpv6": "disabled",
                        "InstanceMetadataTags": "disabled"
                    },
                    "InstanceId": "i-08c0f5acf3416b7cd",
                    "ImageId": "ami-0c101f26f147fa7fd",
                    "State": {
                        "Code": 16,
                        "Name": "running"
                    },
                    "PrivateDnsName": "ip-172-31-0-4.ec2.internal",
                    "PublicDnsName": "ec2-54-214-230-95.compute-1.amazonaws.com",
                    "StateTransitionReason": "",
                    "AmiLaunchIndex": 0,
                    "InstanceType": "t2.micro",
                    "LaunchTime": "2026-12-16T15:05:08Z",
                    "Placement": {
                        "GroupName": "",
                        "Tenancy": "default",
                        "AvailabilityZone": "us-east-1a"
                    },
                    "KernelId": "None",
                    "Monitoring": {
                        "State": "disabled"
                    },
                    "SubnetId": "subnet-56b0f3317e6113f18",
                    "VpcId": "vpc-9adce57fac3f34a57",
                    "PrivateIpAddress": "172.31.0.4",
                    "PublicIpAddress": "54.214.230.95"
                }
            ]
        }
    ]
}

After attaching elastic IP

# Provision EC2 instance
resource "aws_instance" "ec2" {
  ami           = "ami-0c101f26f147fa7fd"
  instance_type = "t2.micro"
  subnet_id     = "subnet-56b0f3317e6113f18"
  vpc_security_group_ids = [
    "sg-f25ae3a74272ee0b5"
  ]

  tags = {
    Name = "xfusion-ec2"
  }
}

# Provision Elastic IP
resource "aws_eip" "ec2_eip" {
  tags = {
    Name = "xfusion-ec2-eip"
  }
}

resource "aws_eip_association" "eip_association" {
  instance_id = aws_instance.ec2.id
  allocation_id = aws_eip.ec2_eip.id
}


bob@iac-server ~/terraform via 💠 default ➜  terraform init
Initializing the backend...
Initializing provider plugins...
- Reusing previous version of hashicorp/aws from the dependency lock file
- Using previously-installed hashicorp/aws v5.91.0

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary.

bob@iac-server ~/terraform via 💠 default ➜  terraform plan
aws_eip.ec2_eip: Refreshing state... [id=eipalloc-e5fc0f209c4b88420]
aws_instance.ec2: Refreshing state... [id=i-08c0f5acf3416b7cd]

Terraform used the selected providers to generate the following execution plan. Resource
actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # aws_eip_association.eip_association will be created
  + resource "aws_eip_association" "eip_association" {
      + allocation_id        = "eipalloc-e5fc0f209c4b88420"
      + id                   = (known after apply)
      + instance_id          = "i-08c0f5acf3416b7cd"
      + network_interface_id = (known after apply)
      + private_ip_address   = (known after apply)
      + public_ip            = (known after apply)
    }

Plan: 1 to add, 0 to change, 0 to destroy.

────────────────────────────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform can't guarantee to take
exactly these actions if you run "terraform apply" now.

bob@iac-server ~/terraform via 💠 default ➜  terraform apply
aws_eip.ec2_eip: Refreshing state... [id=eipalloc-e5fc0f209c4b88420]
aws_instance.ec2: Refreshing state... [id=i-08c0f5acf3416b7cd]

Terraform used the selected providers to generate the following execution plan. Resource
actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # aws_eip_association.eip_association will be created
  + resource "aws_eip_association" "eip_association" {
      + allocation_id        = "eipalloc-e5fc0f209c4b88420"
      + id                   = (known after apply)
      + instance_id          = "i-08c0f5acf3416b7cd"
      + network_interface_id = (known after apply)
      + private_ip_address   = (known after apply)
      + public_ip            = (known after apply)
    }

Plan: 1 to add, 0 to change, 0 to destroy.

Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes

aws_eip_association.eip_association: Creating...
aws_eip_association.eip_association: Creation complete after 0s [id=eipassoc-43af921beb5b4f617]

Apply complete! Resources: 1 added, 0 changed, 0 destroyed.


bob@iac-server ~/terraform via 💠 default ➜  aws ec2 describe-addresses
{
    "Addresses": [
        {
            "AllocationId": "eipalloc-e5fc0f209c4b88420",
            "AssociationId": "eipassoc-43af921beb5b4f617",
            "Domain": "vpc",
            "NetworkInterfaceId": "eni-788615d578b695635",
            "NetworkInterfaceOwnerId": "000000000000",
            "PrivateIpAddress": "172.31.0.4",
            "Tags": [
                {
                    "Key": "Name",
                    "Value": "xfusion-ec2-eip"
                }
            ],
            "InstanceId": "i-08c0f5acf3416b7cd",
            "PublicIp": "127.158.89.143"
        }
    ]
}