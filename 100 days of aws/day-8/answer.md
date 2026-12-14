Changed the instance type in UI

aws-client ~ ➜  aws ec2 describe-instances
{
    "Reservations": [
        {
            "ReservationId": "r-035087eeb18744925",
            "OwnerId": "440900363606",
            "Groups": [],
            "Instances": [
                {
                    "Architecture": "x86_64",
                    "BlockDeviceMappings": [
                        {
                            "DeviceName": "/dev/xvda",
                            "Ebs": {
                                "AttachTime": "2026-12-14T14:38:27.000Z",
                                "DeleteOnTermination": true,
                                "Status": "attached",
                                "VolumeId": "vol-04b3700fe3e6ba4ab",
                                "EbsCardIndex": 0
                            }
                        }
                    ],
                    "ClientToken": "480d7edb-8a15-4783-84f4-90385f67edac",
                    "EbsOptimized": false,
                    "EnaSupport": true,
                    "Hypervisor": "xen",
                    "NetworkInterfaces": [
                        {
                            "Association": {
                                "IpOwnerId": "amazon",
                                "PublicDnsName": "ec2-3-80-63-196.compute-1.amazonaws.com",
                                "PublicIp": "3.80.63.196"
                            },
                            "Attachment": {
                                "AttachTime": "2026-12-14T14:38:26.000Z",
                                "AttachmentId": "eni-attach-0c1a43c70840b0d87",
                                "DeleteOnTermination": true,
                                "DeviceIndex": 0,
                                "Status": "attached",
                                "NetworkCardIndex": 0
                            },
                            "Description": "",
                            "Groups": [
                                {
                                    "GroupId": "sg-0a1986aeda50982ef",
                                    "GroupName": "default"
                                }
                            ],
                            "Ipv6Addresses": [],
                            "MacAddress": "0a:ff:d8:dc:bb:e9",
                            "NetworkInterfaceId": "eni-09eba97c4d814572f",
                            "OwnerId": "440900363606",
                            "PrivateDnsName": "ip-172-31-19-57.ec2.internal",
                            "PrivateIpAddress": "172.31.19.57",
                            "PrivateIpAddresses": [
                                {
                                    "Association": {
                                        "IpOwnerId": "amazon",
                                        "PublicDnsName": "ec2-3-80-63-196.compute-1.amazonaws.com",
                                        "PublicIp": "3.80.63.196"
                                    },
                                    "Primary": true,
                                    "PrivateDnsName": "ip-172-31-19-57.ec2.internal",
                                    "PrivateIpAddress": "172.31.19.57"
                                }
                            ],
                            "SourceDestCheck": true,
                            "Status": "in-use",
                            "SubnetId": "subnet-0ca0bbeb93db935b4",
                            "VpcId": "vpc-063b114e743cb8efc",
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
                            "GroupId": "sg-0a1986aeda50982ef",
                            "GroupName": "default"
                        }
                    ],
                    "SourceDestCheck": true,
                    "Tags": [
                        {
                            "Key": "Name",
                            "Value": "xfusion-ec2"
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
                    "UsageOperationUpdateTime": "2026-12-14T14:38:26.000Z",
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
                    "InstanceId": "i-0c4ebc3ce0db16db7",
                    "ImageId": "ami-0c101f26f147fa7fd",
                    "State": {
                        "Code": 16,
                        "Name": "running"
                    },
                    "PrivateDnsName": "ip-172-31-19-57.ec2.internal",
                    "PublicDnsName": "ec2-3-80-63-196.compute-1.amazonaws.com",
                    "StateTransitionReason": "",
                    "AmiLaunchIndex": 0,
                    "ProductCodes": [],
                    "InstanceType": "t2.micro",
                    "LaunchTime": "2026-12-14T14:38:26.000Z",
                    "Placement": {
                        "AvailabilityZoneId": "use1-az4",
                        "GroupName": "",
                        "Tenancy": "default",
                        "AvailabilityZone": "us-east-1c"
                    },
                    "Monitoring": {
                        "State": "disabled"
                    },
                    "SubnetId": "subnet-0ca0bbeb93db935b4",
                    "VpcId": "vpc-063b114e743cb8efc",
                    "PrivateIpAddress": "172.31.19.57",
                    "PublicIpAddress": "3.80.63.196"
                }
            ]
        }
    ]
}


aws-client ~ ➜  aws ec2 describe-instance-attribute --instance-id i-0c4ebc3ce0db16db7 --attribute disableApiStop
{
    "InstanceId": "i-0c4ebc3ce0db16db7",
    "DisableApiStop": {
        "Value": true
    }
}