aws-client ~ ➜  aws ec2 describe-instances
{
    "Reservations": [
        {
            "ReservationId": "r-03195dff254a03cda",
            "OwnerId": "113749894636",
            "Groups": [],
            "Instances": [
                {
                    "Architecture": "x86_64",
                    "BlockDeviceMappings": [
                        {
                            "DeviceName": "/dev/xvda",
                            "Ebs": {
                                "AttachTime": "2026-12-24T06:50:54.000Z",
                                "DeleteOnTermination": true,
                                "Status": "attached",
                                "VolumeId": "vol-0ae70d19541fafc1e",
                                "EbsCardIndex": 0
                            }
                        }
                    ],
                    "ClientToken": "f37b631b-b1bd-4da3-828e-deb4a224150f",
                    "EbsOptimized": false,
                    "EnaSupport": true,
                    "Hypervisor": "xen",
                    "NetworkInterfaces": [
                        {
                            "Association": {
                                "IpOwnerId": "amazon",
                                "PublicDnsName": "ec2-3-92-216-229.compute-1.amazonaws.com",
                                "PublicIp": "3.92.216.229"
                            },
                            "Attachment": {
                                "AttachTime": "2026-12-24T06:50:53.000Z",
                                "AttachmentId": "eni-attach-04141b9d493de94dc",
                                "DeleteOnTermination": true,
                                "DeviceIndex": 0,
                                "Status": "attached",
                                "NetworkCardIndex": 0
                            },
                            "Description": "",
                            "Groups": [
                                {
                                    "GroupId": "sg-0a36f700951862b83",
                                    "GroupName": "default"
                                }
                            ],
                            "Ipv6Addresses": [],
                            "MacAddress": "12:ff:ec:b6:07:11",
                            "NetworkInterfaceId": "eni-013e09eefd4da0890",
                            "OwnerId": "113749894636",
                            "PrivateDnsName": "ip-172-31-90-60.ec2.internal",
                            "PrivateIpAddress": "172.31.90.60",
                            "PrivateIpAddresses": [
                                {
                                    "Association": {
                                        "IpOwnerId": "amazon",
                                        "PublicDnsName": "ec2-3-92-216-229.compute-1.amazonaws.com",
                                        "PublicIp": "3.92.216.229"
                                    },
                                    "Primary": true,
                                    "PrivateDnsName": "ip-172-31-90-60.ec2.internal",
                                    "PrivateIpAddress": "172.31.90.60"
                                }
                            ],
                            "SourceDestCheck": true,
                            "Status": "in-use",
                            "SubnetId": "subnet-0d5dfa8981416bfdd",
                            "VpcId": "vpc-06ee384184adbbcd5",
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
                            "GroupId": "sg-0a36f700951862b83",
                            "GroupName": "default"
                        }
                    ],
                    "SourceDestCheck": true,
                    "Tags": [
                        {
                            "Key": "Name",
                            "Value": "datacenter-ec2"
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
                    "UsageOperationUpdateTime": "2026-12-24T06:50:53.000Z",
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
                    "InstanceId": "i-0d9e673a562bbf887",
                    "ImageId": "ami-0c101f26f147fa7fd",
                    "State": {
                        "Code": 16,
                        "Name": "running"
                    },
                    "PrivateDnsName": "ip-172-31-90-60.ec2.internal",
                    "PublicDnsName": "ec2-3-92-216-229.compute-1.amazonaws.com",
                    "StateTransitionReason": "",
                    "AmiLaunchIndex": 0,
                    "ProductCodes": [],
                    "InstanceType": "t2.micro",
                    "LaunchTime": "2026-12-24T06:50:53.000Z",
                    "Placement": {
                        "AvailabilityZoneId": "use1-az2",
                        "GroupName": "",
                        "Tenancy": "default",
                        "AvailabilityZone": "us-east-1d"
                    },
                    "Monitoring": {
                        "State": "disabled"
                    },
                    "SubnetId": "subnet-0d5dfa8981416bfdd",
                    "VpcId": "vpc-06ee384184adbbcd5",
                    "PrivateIpAddress": "172.31.90.60",
                    "PublicIpAddress": "3.92.216.229"
                }
            ]
        }
    ]
}


aws-client ~ ➜  aws ec2 terminate-instances --instance-ids i-0d9e673a562bbf887
{
    "TerminatingInstances": [
        {
            "InstanceId": "i-0d9e673a562bbf887",
            "CurrentState": {
                "Code": 32,
                "Name": "shutting-down"
            },
            "PreviousState": {
                "Code": 16,
                "Name": "running"
            }
        }
    ]
}

aws-client ~ ➜  aws ec2 describe-instances | grep "terminated"
                        "Name": "terminated"