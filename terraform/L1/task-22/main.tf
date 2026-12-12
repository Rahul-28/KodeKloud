resource "aws_cloudformation_stack" "nautilus_stack" {
  name = "nautilus-stack"

  template_body = jsonencode({
    Resources = {
      NautilusBucket = {
        Type = "AWS::S3::Bucket"
        Properties = {
          BucketName = "nautilus-bucket-310739906"
          VersioningConfiguration = {
            Status = "Enabled"
          }
        }
      }
    }
  })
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
commands will detect it and remind you to do so if necessary.

bob@iac-server ~/terraform via 💠 default ➜  terraform plan

Terraform used the selected providers to generate the following
execution plan. Resource actions are indicated with the following
symbols:
  + create

Terraform will perform the following actions:

  # aws_cloudformation_stack.nautilus_stack will be created
  + resource "aws_cloudformation_stack" "nautilus_stack" {
      + id            = (known after apply)
      + name          = "nautilus-stack"
      + outputs       = (known after apply)
      + parameters    = (known after apply)
      + policy_body   = (known after apply)
      + tags_all      = (known after apply)
      + template_body = jsonencode(
            {
              + Resources = {
                  + NautilusBucket = {
                      + Properties = {
                          + BucketName              = "nautilus-bucket-310739906"
                          + VersioningConfiguration = {
                              + Status = "Enabled"
                            }
                        }
                      + Type       = "AWS::S3::Bucket"
                    }
                }
            }
        )
    }

Plan: 1 to add, 0 to change, 0 to destroy.

──────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform
can't guarantee to take exactly these actions if you run "terraform
apply" now.

bob@iac-server ~/terraform via 💠 default ➜  terraform apply -auto-approve

Terraform used the selected providers to generate the following
execution plan. Resource actions are indicated with the following
symbols:
  + create

Terraform will perform the following actions:

  # aws_cloudformation_stack.nautilus_stack will be created
  + resource "aws_cloudformation_stack" "nautilus_stack" {
      + id            = (known after apply)
      + name          = "nautilus-stack"
      + outputs       = (known after apply)
      + parameters    = (known after apply)
      + policy_body   = (known after apply)
      + tags_all      = (known after apply)
      + template_body = jsonencode(
            {
              + Resources = {
                  + NautilusBucket = {
                      + Properties = {
                          + BucketName              = "nautilus-bucket-310739906"
                          + VersioningConfiguration = {
                              + Status = "Enabled"
                            }
                        }
                      + Type       = "AWS::S3::Bucket"
                    }
                }
            }
        )
    }

Plan: 1 to add, 0 to change, 0 to destroy.
aws_cloudformation_stack.nautilus_stack: Creating...
aws_cloudformation_stack.nautilus_stack: Still creating... [10s elapsed]
aws_cloudformation_stack.nautilus_stack: Creation complete after 11s [id=arn:aws:cloudformation:us-east-1:000000000000:stack/nautilus-stack/b6339ac8-af37-4053-9f7b-8e31d8020006]

Apply complete! Resources: 1 added, 0 changed, 0 destroyed.


bob@iac-server ~/terraform via 💠 default ➜  aws cloudformation list-stacks
{
    "StackSummaries": [
        {
            "StackId": "arn:aws:cloudformation:us-east-1:000000000000:stack/nautilus-stack/b6339ac8-af37-4053-9f7b-8e31d8020006",
            "StackName": "nautilus-stack",
            "CreationTime": "2026-12-12T05:47:42.597796Z",
            "LastUpdatedTime": "2026-12-12T05:47:42.597796Z",
            "StackStatus": "CREATE_COMPLETE",
            "DriftInformation": {
                "StackDriftStatus": "NOT_CHECKED"
            }
        }
    ]
}

bob@iac-server ~/terraform via 💠 default ➜  aws s3 ls
2026-12-12 05:47:42 nautilus-bucket-310739906

bob@iac-server ~/terraform via 💠 default ➜  aws s3api get-bucket-versioning --bucket nautilus-bucket-310739906
{
    "Status": "Enabled"
}