aws-client ~ ➜  aws iam create-group --group-name iamgroup_mariyam
{
    "Group": {
        "Path": "/",
        "GroupName": "iamgroup_mariyam",
        "GroupId": "AGPAZCN2BV3PZOUPLK7W6",
        "Arn": "arn:aws:iam::623697309407:group/iamgroup_mariyam",
        "CreateDate": "2026-12-27T03:50:16Z"
    }
}

aws-client ~ ➜  aws iam list-groups
{
    "Groups": [
        {
            "Path": "/",
            "GroupName": "iamgroup_mariyam",
            "GroupId": "AGPAZCN2BV3PZOUPLK7W6",
            "Arn": "arn:aws:iam::623697309407:group/iamgroup_mariyam",
            "CreateDate": "2026-12-27T03:50:16Z"
        }
    ]
}