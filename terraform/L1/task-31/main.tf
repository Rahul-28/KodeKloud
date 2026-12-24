#Initial Infra

resource "aws_iam_group" "this" {
  name = "iamgroup_mark"
}

bob@iac-server ~/terraform via 💠 default ➜  aws iam list-groups
{
    "Groups": [
        {
            "Path": "/",
            "GroupName": "iamgroup_mark",
            "GroupId": "tn4zgcbyq4s9ii5bb74m",
            "Arn": "arn:aws:iam::000000000000:group/iamgroup_mark",
            "CreateDate": "2026-12-24T06:18:17.507161Z"
        }
    ]
}

#After deleting the IAM Group

bob@iac-server ~/terraform via 💠 default ➜  terraform destroy -auto-approve
aws_iam_group.this: Refreshing state... [id=iamgroup_mark]

Terraform used the selected providers to generate the following
execution plan. Resource actions are indicated with the following
symbols:
  - destroy

Terraform will perform the following actions:

  # aws_iam_group.this will be destroyed
  - resource "aws_iam_group" "this" {
      - arn       = "arn:aws:iam::000000000000:group/iamgroup_mark" -> null
      - id        = "iamgroup_mark" -> null
      - name      = "iamgroup_mark" -> null
      - path      = "/" -> null
      - unique_id = "tn4zgcbyq4s9ii5bb74m" -> null
    }

Plan: 0 to add, 0 to change, 1 to destroy.
aws_iam_group.this: Destroying... [id=iamgroup_mark]
aws_iam_group.this: Destruction complete after 0s

Destroy complete! Resources: 1 destroyed.

bob@iac-server ~/terraform via 💠 default ➜  aws iam list-groups
{
    "Groups": []
}