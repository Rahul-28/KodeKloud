Elastic IP association was done in UI

aws-client ~ ➜  aws ec2 describe-instances
{
    "Reservations": [
        {
            "ReservationId": "r-0b2e4895965e2592b",
            "OwnerId": "769337942107",
            "Groups": [],
            "Instances": [
                {
                    "Architecture": "x86_64",
                    "BlockDeviceMappings": [
                        {
                            "DeviceName": "/dev/xvda",
                            "Ebs": {
                                "AttachTime": "2026-12-17T15:04:12.603Z",
                                "DeleteOnTermination": true,
                                "Status": "attached",
                                "VolumeId": "vol-0df9f600bfce45585",
                                "EbsCardIndex": 0
                            }
                        }
                    ],
                    "ClientToken": "3e4c9beb-4bcd-43b2-8bfb-4ddff0c7ef91",
                    "EbsOptimized": false,
                    "EnaSupport": true,
                    "Hypervisor": "xen",
                    "NetworkInterfaces": [
                        {
                            "Association": {
                                "IpOwnerId": "769337942107",
                                "PublicDnsName": "ec2-13-219-158-69.compute-1.amazonaws.com",
                                "PublicIp": "13.219.158.69"
                            },
                            "Attachment": {
                                "AttachTime": "2026-12-17T15:04:12.000Z",
                                "AttachmentId": "eni-attach-0e331716f64fffbbe",
                                "DeleteOnTermination": true,
                                "DeviceIndex": 0,
                                "Status": "attached",
                                "NetworkCardIndex": 0
                            },
                            "Description": "",
                            "Groups": [
                                {
                                    "GroupId": "sg-03529feb8b737b65e",
                                    "GroupName": "default"
                                }
                            ],
                            "Ipv6Addresses": [],
                            "MacAddress": "02:ff:dc:f5:ad:af",
                            "NetworkInterfaceId": "eni-023658b3da301d853",
                            "OwnerId": "769337942107",
                            "PrivateDnsName": "ip-172-31-9-110.ec2.internal",
                            "PrivateIpAddress": "172.31.9.110",
                            "PrivateIpAddresses": [
                                {
                                    "Association": {
                                        "IpOwnerId": "769337942107",
                                        "PublicDnsName": "ec2-13-219-158-69.compute-1.amazonaws.com",
                                        "PublicIp": "13.219.158.69"
                                    },
                                    "Primary": true,
                                    "PrivateDnsName": "ip-172-31-9-110.ec2.internal",
                                    "PrivateIpAddress": "172.31.9.110"
                                }
                            ],
                            "SourceDestCheck": true,
                            "Status": "in-use",
                            "SubnetId": "subnet-0bd21173db1c86244",
                            "VpcId": "vpc-03c9e415085fc8f77",
                            "InterfaceType": "interface",
                            "Operator": {
                                "Managed": false
                            }
                        }
                    ],
                    "RootDeviceName": "/dev/xvda",
                    "RootDeviceType": "ebs",
                    "SecurityGroups": [
                        {
                            "GroupId": "sg-03529feb8b737b65e",
                            "GroupName": "default"
                        }
                    ],
                    "SourceDestCheck": true,
                    "Tags": [
                        {
                            "Key": "Name",
                            "Value": "nautilus-ec2"
                        }
                    ],
                    "VirtualizationType": "hvm",
                    "CpuOptions": {
                        "CoreCount": 1,
                        "ThreadsPerCore": 1
                    },
                    "CapacityReservationSpecification": {
                        "CapacityReservationPreference": "open"
                    },
                    "HibernationOptions": {
                        "Configured": false
                    },
                    "MetadataOptions": {
                        "State": "applied",
                        "HttpTokens": "required",
                        "HttpPutResponseHopLimit": 2,
                        "HttpEndpoint": "enabled",
                        "HttpProtocolIpv6": "disabled",
                        "InstanceMetadataTags": "disabled"
                    },
                    "EnclaveOptions": {
                        "Enabled": false
                    },
                    "BootMode": "uefi-preferred",
                    "PlatformDetails": "Linux/UNIX",
                    "UsageOperation": "RunInstances",
                    "UsageOperationUpdateTime": "2026-12-17T15:04:12.000Z",
                    "PrivateDnsNameOptions": {
                        "HostnameType": "ip-name",
                        "EnableResourceNameDnsARecord": false,
                        "EnableResourceNameDnsAAAARecord": false
                    },
                    "MaintenanceOptions": {
                        "AutoRecovery": "default",
                        "RebootMigration": "default"
                    },
                    "CurrentInstanceBootMode": "legacy-bios",
                    "NetworkPerformanceOptions": {
                        "BandwidthWeighting": "default"
                    },
                    "Operator": {
                        "Managed": false
                    },
                    "SecondaryInterfaces": [],
                    "InstanceId": "i-0eeb0aa417c379fa5",
                    "ImageId": "ami-0c101f26f147fa7fd",
                    "State": {
                        "Code": 16,
                        "Name": "running"
                    },
                    "PrivateDnsName": "ip-172-31-9-110.ec2.internal",
                    "PublicDnsName": "ec2-13-219-158-69.compute-1.amazonaws.com",
                    "StateTransitionReason": "",
                    "AmiLaunchIndex": 0,
                    "ProductCodes": [],
                    "InstanceType": "t2.micro",
                    "LaunchTime": "2026-12-17T15:04:12.000Z",
                    "Placement": {
                        "AvailabilityZoneId": "use1-az1",
                        "GroupName": "",
                        "Tenancy": "default",
                        "AvailabilityZone": "us-east-1a"
                    },
                    "Monitoring": {
                        "State": "disabled"
                    },
                    "SubnetId": "subnet-0bd21173db1c86244",
                    "VpcId": "vpc-03c9e415085fc8f77",
                    "PrivateIpAddress": "172.31.9.110",
                    "PublicIpAddress": "13.219.158.69"
                }
            ]
        }
    ]
}

aws-client ~ ➜  aws ec2 describe-addresses
{
    "Addresses": [
        {
            "AllocationId": "eipalloc-0b1fc6321a5206c98",
            "AssociationId": "eipassoc-0ac231e95893dc7e0",
            "Domain": "vpc",
            "NetworkInterfaceId": "eni-023658b3da301d853",
            "NetworkInterfaceOwnerId": "769337942107",
            "PrivateIpAddress": "172.31.9.110",
            "Tags": [
                {
                    "Key": "Name",
                    "Value": "nautilus-ec2-eip"
                }
            ],
            "PublicIpv4Pool": "amazon",
            "NetworkBorderGroup": "us-east-1",
            "InstanceId": "i-0eeb0aa417c379fa5",
            "PublicIp": "13.219.158.69"
        }
    ]
}

