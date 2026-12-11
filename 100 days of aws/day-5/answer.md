created the volume in UI

aws-client ~ ➜  aws ec2 describe-volumes
{
    "Volumes": [
        {
            "AvailabilityZoneId": "use1-az6",
            "Iops": 3000,
            "Tags": [
                {
                    "Key": "Name",
                    "Value": "datacenter-volume"
                }
            ],
            "VolumeType": "gp3",
            "MultiAttachEnabled": false,
            "Throughput": 125,
            "Operator": {
                "Managed": false
            },
            "VolumeId": "vol-043b2d19e2efea16c",
            "Size": 2,
            "SnapshotId": "",
            "AvailabilityZone": "us-east-1a",
            "State": "available",
            "CreateTime": "2026-12-11T16:35:07.540Z",
            "Attachments": [],
            "Encrypted": false
        }
    ]
}
