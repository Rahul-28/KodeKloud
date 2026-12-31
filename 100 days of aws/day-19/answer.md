Attached policy iampolicy_ammar to IAM user iamuser_ammar in UI
aws-client ~ ➜  aws iam list-attached-user-policies --user-name iamuser_ammar
{
    "AttachedPolicies": [
        {
            "PolicyName": "iampolicy_ammar",
            "PolicyArn": "arn:aws:iam::605993631845:policy/iampolicy_ammar"
        }
    ]
}