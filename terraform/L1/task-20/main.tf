resource "aws_ssm_parameter" "datacenter-ssm-parameter" {
    name  = "datacenter-ssm-parameter"
    type  = "String"
    value = "datacenter-value"
}

output "ssm_parameter_value" {
    value = aws_ssm_parameter.datacenter-ssm-parameter.value
    sensitive = true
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

  # aws_ssm_parameter.datacenter-ssm-parameter will be created
  + resource "aws_ssm_parameter" "datacenter-ssm-parameter" {
      + arn            = (known after apply)
      + data_type      = (known after apply)
      + has_value_wo   = (known after apply)
      + id             = (known after apply)
      + insecure_value = (known after apply)
      + key_id         = (known after apply)
      + name           = "datacenter-ssm-parameter"
      + tags_all       = (known after apply)
      + tier           = (known after apply)
      + type           = "String"
      + value          = (sensitive value)
      + value_wo       = (write-only attribute)
      + version        = (known after apply)
    }

Plan: 1 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + ssm_parameter_value = (sensitive value)

──────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform
can't guarantee to take exactly these actions if you run "terraform
apply" now.

bob@iac-server ~/terraform via 💠 default ➜  terraform apply

Terraform used the selected providers to generate the following
execution plan. Resource actions are indicated with the following
symbols:
  + create

Terraform will perform the following actions:

  # aws_ssm_parameter.datacenter-ssm-parameter will be created
  + resource "aws_ssm_parameter" "datacenter-ssm-parameter" {
      + arn            = (known after apply)
      + data_type      = (known after apply)
      + has_value_wo   = (known after apply)
      + id             = (known after apply)
      + insecure_value = (known after apply)
      + key_id         = (known after apply)
      + name           = "datacenter-ssm-parameter"
      + tags_all       = (known after apply)
      + tier           = (known after apply)
      + type           = "String"
      + value          = (sensitive value)
      + value_wo       = (write-only attribute)
      + version        = (known after apply)
    }

Plan: 1 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + ssm_parameter_value = (sensitive value)

Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes

aws_ssm_parameter.datacenter-ssm-parameter: Creating...
aws_ssm_parameter.datacenter-ssm-parameter: Creation complete after 1s [id=datacenter-ssm-parameter]

Apply complete! Resources: 1 added, 0 changed, 0 destroyed.

Outputs:

ssm_parameter_value = <sensitive>

bob@iac-server ~/terraform via 💠 default ➜  aws ssm get-parameter --name datacenter-ssm-parameter --region us-east-1
{
    "Parameter": {
        "Name": "datacenter-ssm-parameter",
        "Type": "String",
        "Value": "datacenter-value",
        "Version": 1,
        "LastModifiedDate": 1796832252.493,
        "ARN": "arn:aws:ssm:us-east-1:000000000000:parameter/datacenter-ssm-parameter",
        "DataType": "text"
    }
}