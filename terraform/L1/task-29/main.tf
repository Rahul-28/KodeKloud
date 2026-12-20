
bob@iac-server ~/terraform via 💠 default ➜  aws s3 ls
2026-12-20 04:33:26 devops-bck-897115275

bob@iac-server ~/terraform via 💠 default ✖ aws s3 cp s3://devops-bck-897115275 /opt/s3-backup/ --recursive
download: s3://devops-bck-897115275/devops.txt to ../../../opt/s3-backup/devops.txt

bob@iac-server ~/terraform via 💠 default ✖ aws s3 rb s3://devops-bck-897115275 --force
delete: s3://devops-bck-897115275/devops.txt
remove_bucket: devops-bck-897115275

bob@iac-server ~/terraform via 💠 default ➜  aws s3 ls