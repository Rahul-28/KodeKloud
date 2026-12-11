resource "aws_cloudwatch_log_group" "datacenter-log-group" {
 name = "datacenter-log-group"
}

resource "aws_cloudwatch_log_stream" "datacenter-log-stream" {
 name = "datacenter-log-stream"
 log_group_name = aws_cloudwatch_log_group.datacenter-log-group.name
}

bob@iac-server ~/terraform via 💠 default ➜  terraform init
Initializing the backend...
Initializing provider plugins...
- Finding hashicorp/aws versions matching "5.91.0"...
- Installing hashicorp/aws v5.91.0...
- Installed hashicorp/aws v5.91.0 (signed by HashiCorp)
Terraform has created a lock file .terraform.lock.hcl to record the provider
selections it made above. Include this file in your version control repository
so that Terraform can guarantee to make the same selections by default when
you run "terraform init" in the future.

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary

bob@iac-server ~/terraform via 💠 default ➜  terraform plan

Terraform used the selected providers to generate the following execution plan.
Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # aws_cloudwatch_log_group.datacenter-log-group will be created
  + resource "aws_cloudwatch_log_group" "datacenter-log-group" {
      + arn               = (known after apply)
      + id                = (known after apply)
      + log_group_class   = (known after apply)
      + name              = "datacenter-log-group"
      + name_prefix       = (known after apply)
      + retention_in_days = 0
      + skip_destroy      = false
      + tags_all          = (known after apply)
    }

  # aws_cloudwatch_log_stream.datacenter-log-stream will be created
  + resource "aws_cloudwatch_log_stream" "datacenter-log-stream" {
      + arn            = (known after apply)
      + id             = (known after apply)
      + log_group_name = "datacenter-log-group"
      + name           = "datacenter-log-stream"
    }

Plan: 2 to add, 0 to change, 0 to destroy.

────────────────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform can't
guarantee to take exactly these actions if you run "terraform apply" now.

bob@iac-server ~/terraform via 💠 default ➜  terraform apply

Terraform used the selected providers to generate the following execution plan.
Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # aws_cloudwatch_log_group.datacenter-log-group will be created
  + resource "aws_cloudwatch_log_group" "datacenter-log-group" {
      + arn               = (known after apply)
      + id                = (known after apply)
      + log_group_class   = (known after apply)
      + name              = "datacenter-log-group"
      + name_prefix       = (known after apply)
      + retention_in_days = 0
      + skip_destroy      = false
      + tags_all          = (known after apply)
    }

  # aws_cloudwatch_log_stream.datacenter-log-stream will be created
  + resource "aws_cloudwatch_log_stream" "datacenter-log-stream" {
      + arn            = (known after apply)
      + id             = (known after apply)
      + log_group_name = "datacenter-log-group"
      + name           = "datacenter-log-stream"
    }

Plan: 2 to add, 0 to change, 0 to destroy.

Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes

aws_cloudwatch_log_group.datacenter-log-group: Creating...
aws_cloudwatch_log_group.datacenter-log-group: Creation complete after 1s [id=datacenter-log-group]
aws_cloudwatch_log_stream.datacenter-log-stream: Creating...
aws_cloudwatch_log_stream.datacenter-log-stream: Creation complete after 0s [id=datacenter-log-stream]

Apply complete! Resources: 2 added, 0 changed, 0 destroyed.


bob@iac-server ~/terraform via 💠 default ➜  aws logs describe-log-streams --log-group-name "datacenter-log-group"
{
    "logStreams": [
        {
            "logStreamName": "datacenter-log-stream",
            "creationTime": 1797005733580,
            "arn": "arn:aws:logs:us-east-1:000000000000:log-group:datacenter-log-group:log-stream:datacenter-log-stream",
            "storedBytes": 0
        }
    ]
}

bob@iac-server ~/terraform via 💠 default ➜  aws logs describe-log-groups
{
    "logGroups": [
        {
            "logGroupName": "datacenter-log-group",
            "creationTime": 1797005733538,
            "metricFilterCount": 0,
            "arn": "arn:aws:logs:us-east-1:000000000000:log-group:datacenter-log-group:*",
            "storedBytes": 0
        }
    ]
}