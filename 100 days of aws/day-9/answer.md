Changed the instance type in UI

aws-client ~ ➜  aws ec2 describe-instances
{
    "Reservations": [
        {
            "ReservationId": "r-053016ea12449a9f9",
            "OwnerId": "936335590072",
            "Groups": [],
            "Instances": [
                {
                    "Architecture": "x86_64",
                    "BlockDeviceMappings": [
                        {
                            "DeviceName": "/dev/xvda",
                            "Ebs": {
                                "AttachTime": "2026-12-15T15:36:43.316Z",
                                "DeleteOnTermination": true,
                                "Status": "attached",
                                "VolumeId": "vol-00e82f68b6c643249",
                                "EbsCardIndex": 0
                            }
                        }
                    ],
                    "ClientToken": "0db2f438-1a28-442c-a541-cd8087451fd6",
                    "EbsOptimized": false,
                    "EnaSupport": true,
                    "Hypervisor": "xen",
                    "NetworkInterfaces": [
                        {
                            "Association": {
                                "IpOwnerId": "amazon",
                                "PublicDnsName": "ec2-3-223-127-252.compute-1.amazonaws.com",
                                "PublicIp": "3.223.127.252"
                            },
                            "Attachment": {
                                "AttachTime": "2026-12-15T15:36:43.000Z",
                                "AttachmentId": "eni-attach-0b911eee30c1ab2f7",
                                "DeleteOnTermination": true,
                                "DeviceIndex": 0,
                                "Status": "attached",
                                "NetworkCardIndex": 0
                            },
                            "Description": "",
                            "Groups": [
                                {
                                    "GroupId": "sg-0a90255f076c17e86",
                                    "GroupName": "default"
                                }
                            ],
                            "Ipv6Addresses": [],
                            "MacAddress": "02:ff:f8:4c:c2:61",
                            "NetworkInterfaceId": "eni-098b303316ee412fc",
                            "OwnerId": "936335590072",
                            "PrivateDnsName": "ip-172-31-5-208.ec2.internal",
                            "PrivateIpAddress": "172.31.5.208",
                            "PrivateIpAddresses": [
                                {
                                    "Association": {
                                        "IpOwnerId": "amazon",
                                        "PublicDnsName": "ec2-3-223-127-252.compute-1.amazonaws.com",
                                        "PublicIp": "3.223.127.252"
                                    },
                                    "Primary": true,
                                    "PrivateDnsName": "ip-172-31-5-208.ec2.internal",
                                    "PrivateIpAddress": "172.31.5.208"
                                }
                            ],
                            "SourceDestCheck": true,
                            "Status": "in-use",
                            "SubnetId": "subnet-0f631faaafdd9e69b",
                            "VpcId": "vpc-07233796a8f789429",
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
                            "GroupId": "sg-0a90255f076c17e86",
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
                    "UsageOperationUpdateTime": "2026-12-15T15:36:43.000Z",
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
                    "InstanceId": "i-08bd0408bbd24532e",
                    "ImageId": "ami-0c101f26f147fa7fd",
                    "State": {
                        "Code": 16,
                        "Name": "running"
                    },
                    "PrivateDnsName": "ip-172-31-5-208.ec2.internal",
                    "PublicDnsName": "ec2-3-223-127-252.compute-1.amazonaws.com",
                    "StateTransitionReason": "",
                    "AmiLaunchIndex": 0,
                    "ProductCodes": [],
                    "InstanceType": "t2.micro",
                    "LaunchTime": "2026-12-15T15:36:43.000Z",
                    "Placement": {
                        "AvailabilityZoneId": "use1-az1",
                        "GroupName": "",
                        "Tenancy": "default",
                        "AvailabilityZone": "us-east-1a"
                    },
                    "Monitoring": {
                        "State": "disabled"
                    },
                    "SubnetId": "subnet-0f631faaafdd9e69b",
                    "VpcId": "vpc-07233796a8f789429",
                    "PrivateIpAddress": "172.31.5.208",
                    "PublicIpAddress": "3.223.127.252"
                }
            ]
        }
    ]
}


aws ec2 describe-instance-attribute --instance-id i-08bd0408bbd24532e --attribute disableApiTermination
{
    "DisableApiTermination": {
        "Value": true
    },
    "InstanceId": "i-08bd0408bbd24532e"
}