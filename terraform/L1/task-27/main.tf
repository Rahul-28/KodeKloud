Initial infra
# Create IAM user
resource "aws_iam_user" "user" {
  name = "iamuser_mariyam"

  tags = {
    Name = "iamuser_mariyam"
  }
}

# Create IAM Policy
resource "aws_iam_policy" "policy" {
  name        = "iampolicy_mariyam"
  description = "IAM policy allowing EC2 read actions for mariyam"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["ec2:Read*"]
        Resource = "*"
      }
    ]
  })
}

After Policy attachment
# Create IAM user
resource "aws_iam_user" "user" {
  name = "iamuser_mariyam"

  tags = {
    Name = "iamuser_mariyam"
  }
}

# Create IAM Policy
resource "aws_iam_policy" "policy" {
  name        = "iampolicy_mariyam"
  description = "IAM policy allowing EC2 read actions for mariyam"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["ec2:Read*"]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_user_policy_attachment" "test-attach" {
  user       = aws_iam_user.user.name
  policy_arn = aws_iam_policy.policy.arn
}

bob@iac-server ~/terraform via 💠 default ➜  terraform init
Initializing the backend...
Initializing provider plugins...
- Reusing previous version of hashicorp/aws from the dependency lock file
- Using previously-installed hashicorp/aws v5.91.0

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary.

bob@iac-server ~/terraform via 💠 default ➜  terraform plan
aws_iam_policy.policy: Refreshing state... [id=arn:aws:iam::000000000000:policy/iampolicy_mariyam]
aws_iam_user.user: Refreshing state... [id=iamuser_mariyam]

Terraform used the selected providers to generate the following execution plan. Resource
actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # aws_iam_user_policy_attachment.test-attach will be created
  + resource "aws_iam_user_policy_attachment" "test-attach" {
      + id         = (known after apply)
      + policy_arn = "arn:aws:iam::000000000000:policy/iampolicy_mariyam"
      + user       = "iamuser_mariyam"
    }

Plan: 1 to add, 0 to change, 0 to destroy.

────────────────────────────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform can't guarantee to take
exactly these actions if you run "terraform apply" now.

bob@iac-server ~/terraform via 💠 default ➜  terraform apply -auto-approve
aws_iam_user.user: Refreshing state... [id=iamuser_mariyam]
aws_iam_policy.policy: Refreshing state... [id=arn:aws:iam::000000000000:policy/iampolicy_mariyam]

Terraform used the selected providers to generate the following execution plan. Resource
actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # aws_iam_user_policy_attachment.test-attach will be created
  + resource "aws_iam_user_policy_attachment" "test-attach" {
      + id         = (known after apply)
      + policy_arn = "arn:aws:iam::000000000000:policy/iampolicy_mariyam"
      + user       = "iamuser_mariyam"
    }

Plan: 1 to add, 0 to change, 0 to destroy.
aws_iam_user_policy_attachment.test-attach: Creating...
aws_iam_user_policy_attachment.test-attach: Creation complete after 0s [id=iamuser_mariyam-20261217150017841000000001]

Apply complete! Resources: 1 added, 0 changed, 0 destroyed.

bob@iac-server ~/terraform via 💠 default ➜  aws iam list-attached-user-policies --user-name iamuser_mariyam
{
    "AttachedPolicies": [
        {
            "PolicyName": "iampolicy_mariyam",
            "PolicyArn": "arn:aws:iam::000000000000:policy/iampolicy_mariyam"
        }
    ]
}