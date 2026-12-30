
aws-client ~ ➜  cat > policy.json << 'EOF'
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": "ec2:Describe*",
      "Resource": "*"
    }
  ]
}
EOF

aws-client ~ ➜  aws iam create-policy \
  --policy-name iampolicy_siva \
  --policy-document file://policy.json
{
    "Policy": {
        "PolicyName": "iampolicy_siva",
        "PolicyId": "ANPA5MAW6Z7BQEFKVNY3V",
        "Arn": "arn:aws:iam::919171157955:policy/iampolicy_siva",
        "Path": "/",
        "DefaultVersionId": "v1",
        "AttachmentCount": 0,
        "PermissionsBoundaryUsageCount": 0,
        "IsAttachable": true,
        "CreateDate": "2026-12-30T15:25:41Z",
        "UpdateDate": "2026-12-30T15:25:41Z"
    }
}
