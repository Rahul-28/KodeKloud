Changed the instance type in UI

aws-client ~ ➜  aws ec2 describe-instances
{
    "Reservations": [
        {
            "ReservationId": "r-061786c94df464097",
            "OwnerId": "110058789130",
            "Groups": [],
            "Instances": [
                {
                    "Architecture": "x86_64",
                    "BlockDeviceMappings": [
                        {
                            "DeviceName": "/dev/xvda",
                            "Ebs": {
                                "AttachTime": "2026-12-13T06:31:04.000Z",
                                "DeleteOnTermination": true,
                                "Status": "attached",
                                "VolumeId": "vol-0c3ea92e8853be09c",
                                "EbsCardIndex": 0
                            }
                        }
                    ],
                    "ClientToken": "c7457427-e623-4b27-9461-12559197164f",
                    "EbsOptimized": false,
                    "EnaSupport": true,
                    "Hypervisor": "xen",
                    "NetworkInterfaces": [
                        {
                            "Association": {
                                "IpOwnerId": "amazon",
                                "PublicDnsName": "ec2-98-91-206-195.compute-1.amazonaws.com",
                                "PublicIp": "98.91.206.195"
                            },
                            "Attachment": {
                                "AttachTime": "2026-12-13T06:31:03.000Z",
                                "AttachmentId": "eni-attach-0a79c11449b84e950",
                                "DeleteOnTermination": true,
                                "DeviceIndex": 0,
                                "Status": "attached",
                                "NetworkCardIndex": 0
                            },
                            "Description": "",
                            "Groups": [
                                {
                                    "GroupId": "sg-043a79674c2be91bc",
                                    "GroupName": "default"
                                }
                            ],
                            "Ipv6Addresses": [],
                            "MacAddress": "0a:ff:f1:4c:85:f3",
                            "NetworkInterfaceId": "eni-0679a2294499d3037",
                            "OwnerId": "110058789130",
                            "PrivateDnsName": "ip-172-31-22-144.ec2.internal",
                            "PrivateIpAddress": "172.31.22.144",
                            "PrivateIpAddresses": [
                                {
                                    "Association": {
                                        "IpOwnerId": "amazon",
                                        "PublicDnsName": "ec2-98-91-206-195.compute-1.amazonaws.com",
                                        "PublicIp": "98.91.206.195"
                                    },
                                    "Primary": true,
                                    "PrivateDnsName": "ip-172-31-22-144.ec2.internal",
                                    "PrivateIpAddress": "172.31.22.144"
                                }
                            ],
                            "SourceDestCheck": true,
                            "Status": "in-use",
                            "SubnetId": "subnet-03cebd9963d9825c2",
                            "VpcId": "vpc-06d38496f774f580c",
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
                            "GroupId": "sg-043a79674c2be91bc",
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
                    "UsageOperationUpdateTime": "2026-12-13T06:31:03.000Z",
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
                    "InstanceId": "i-05c69c83909e0cb72",
                    "ImageId": "ami-0c101f26f147fa7fd",
                    "State": {
                        "Code": 16,
                        "Name": "running"
                    },
                    "PrivateDnsName": "ip-172-31-22-144.ec2.internal",
                    "PublicDnsName": "ec2-98-91-206-195.compute-1.amazonaws.com",
                    "StateTransitionReason": "",
                    "AmiLaunchIndex": 0,
                    "ProductCodes": [],
                    "InstanceType": "t2.nano",
                    "LaunchTime": "2026-12-13T06:38:10.000Z",
                    "Placement": {
                        "AvailabilityZoneId": "use1-az4",
                        "GroupName": "",
                        "Tenancy": "default",
                        "AvailabilityZone": "us-east-1a"
                    },
                    "Monitoring": {
                        "State": "disabled"
                    },
                    "SubnetId": "subnet-03cebd9963d9825c2",
                    "VpcId": "vpc-06d38496f774f580c",
                    "PrivateIpAddress": "172.31.22.144",
                    "PublicIpAddress": "98.91.206.195"
                }
            ]
        }
    ]
}

aws-client ~ ➜  aws ec2 describe-instances | grep "nano"
                    "InstanceType": "t2.nano",