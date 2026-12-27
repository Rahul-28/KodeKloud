#Initial Infra

resource "aws_s3_bucket" "my_bucket" {
  bucket = "datacenter-cp-363848865"
  acl    = "private"

  tags = {
    Name        = "datacenter-cp-363848865"
  }
}

bob@iac-server ~/terraform via 💠 default ➜  aws s3 ls s3://datacenter-cp-363848865

#After copying the file to the bucket

bob@iac-server ~/terraform via 💠 default ✖ aws s3 cp /tmp/datacenter.t
xt s3://datacenter-cp-363848865
upload: ../../../tmp/datacenter.txt to s3://datacenter-cp-363848865/datacenter.txt

bob@iac-server ~/terraform via 💠 default ➜  aws s3 ls s3://datacenter-cp-363848865
2026-12-27 03:34:11         27 datacenter.txt