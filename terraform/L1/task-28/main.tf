Initial Infra

resource "aws_s3_bucket" "s3_ran_bucket" {
  bucket = "nautilus-s3-797759500"
  acl    = "private"

  tags = {
    Name        = "nautilus-s3-797759500"
  }
}

bob@iac-server ~/terraform via 💠 default ➜  aws s3api get-bucket-versioning  --bucket nautilus-s3-797759500

After adding versioning

resource "aws_s3_bucket" "s3_ran_bucket" {
  bucket = "nautilus-s3-797759500"
  acl    = "private"

  tags = {
    Name        = "nautilus-s3-797759500"
  }
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.s3_ran_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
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
aws_s3_bucket.s3_ran_bucket: Refreshing state... [id=nautilus-s3-797759500]

Terraform used the selected providers to generate the following execution plan. Resource
actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # aws_s3_bucket_versioning.versioning will be created
  + resource "aws_s3_bucket_versioning" "versioning" {
      + bucket = "nautilus-s3-797759500"
      + id     = (known after apply)

      + versioning_configuration {
          + mfa_delete = (known after apply)
          + status     = "Enabled"
        }
    }

Plan: 1 to add, 0 to change, 0 to destroy.
╷
│ Warning: Argument is deprecated
│ 
│   with aws_s3_bucket.s3_ran_bucket,
│   on main.tf line 3, in resource "aws_s3_bucket" "s3_ran_bucket":
│    3:   acl    = "private"
│ 
│ acl is deprecated. Use the aws_s3_bucket_acl resource instead.
│ 
│ (and one more similar warning elsewhere)
╵

────────────────────────────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform can't guarantee to take
exactly these actions if you run "terraform apply" now.

bob@iac-server ~/terraform via 💠 default ➜  terraform apply -auto-approve
aws_s3_bucket.s3_ran_bucket: Refreshing state... [id=nautilus-s3-797759500]

Terraform used the selected providers to generate the following execution plan. Resource
actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # aws_s3_bucket_versioning.versioning will be created
  + resource "aws_s3_bucket_versioning" "versioning" {
      + bucket = "nautilus-s3-797759500"
      + id     = (known after apply)

      + versioning_configuration {
          + mfa_delete = (known after apply)
          + status     = "Enabled"
        }
    }

Plan: 1 to add, 0 to change, 0 to destroy.
aws_s3_bucket_versioning.versioning: Creating...
aws_s3_bucket_versioning.versioning: Creation complete after 1s [id=nautilus-s3-797759500]
╷
│ Warning: Argument is deprecated
│ 
│   with aws_s3_bucket.s3_ran_bucket,
│   on main.tf line 3, in resource "aws_s3_bucket" "s3_ran_bucket":
│    3:   acl    = "private"
│ 
│ acl is deprecated. Use the aws_s3_bucket_acl resource instead.
│ 
│ (and one more similar warning elsewhere)
╵

Apply complete! Resources: 1 added, 0 changed, 0 destroyed.


bob@iac-server ~/terraform via 💠 default ➜  aws s3api get-bucket-versioning  --bucket nautilus-s3-797759500
{
    "Status": "Enabled"
}
