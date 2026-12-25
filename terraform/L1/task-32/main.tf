#Initial Infra

resource "aws_iam_role" "role" {
  name = "iamrole_james"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect    = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Name        = "iamrole_james"
  }
}


bob@iac-server ~/terraform via 💠 default ➜  aws iam list-roles
{
    "Roles": [
        {
            "Path": "/",
            "RoleName": "iamrole_james",
            "RoleId": "AROAQAAAAAAAJDUFZBRMO",
            "Arn": "arn:aws:iam::000000000000:role/iamrole_james",
            "CreateDate": "2026-12-25T04:28:05.113368Z",
            "AssumeRolePolicyDocument": {
                "Statement": [
                    {
                        "Action": "sts:AssumeRole",
                        "Effect": "Allow",
                        "Principal": {
                            "Service": "ec2.amazonaws.com"
                        }
                    }
                ],
                "Version": "2012-10-17"
            },
            "MaxSessionDuration": 3600
        }
    ]
}

bob@iac-server ~/terraform via 💠 default ➜  terraform destroy -auto-approve
aws_iam_role.role: Refreshing state... [id=iamrole_james]

Terraform used the selected providers to generate the following
execution plan. Resource actions are indicated with the following
symbols:
  - destroy

Terraform will perform the following actions:

  # aws_iam_role.role will be destroyed
  - resource "aws_iam_role" "role" {
      - arn                   = "arn:aws:iam::000000000000:role/iamrole_james" -> null
      - assume_role_policy    = jsonencode(
            {
              - Statement = [
                  - {
                      - Action    = "sts:AssumeRole"
                      - Effect    = "Allow"
                      - Principal = {
                          - Service = "ec2.amazonaws.com"
                        }
                    },
                ]
              - Version   = "2012-10-17"
            }
        ) -> null
      - create_date           = "2026-12-25T04:28:05Z" -> null
      - force_detach_policies = false -> null
      - id                    = "iamrole_james" -> null
      - managed_policy_arns   = [] -> null
      - max_session_duration  = 3600 -> null
      - name                  = "iamrole_james" -> null
      - path                  = "/" -> null
      - tags                  = {
          - "Name" = "iamrole_james"
        } -> null
      - tags_all              = {
          - "Name" = "iamrole_james"
        } -> null
      - unique_id             = "AROAQAAAAAAAJDUFZBRMO" -> null
        # (3 unchanged attributes hidden)
    }

Plan: 0 to add, 0 to change, 1 to destroy.
aws_iam_role.role: Destroying... [id=iamrole_james]
aws_iam_role.role: Destruction complete after 0s

Destroy complete! Resources: 1 destroyed.

bob@iac-server ~/terraform via 💠 default ➜  aws iam list-roles
{
    "Roles": []
}