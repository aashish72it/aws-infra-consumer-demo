aws_region = "us-east-1"
role_arn   = "arn:aws:iam::<Account>:role/TerraformWorkspaceRole"

s3_bucket_name    = "tf-s3-demo-workspace"
subnet_id         = "subnet-<subnet-id>"
sg_ids            = ["sg-<security-group-id>"]
ec2_ami_id        = "ami-<ami-id>"
ec2_instance_type = "t3.micro"
ec2_name          = "tf_ec2_demo_workspace"

make_noncompliant = false

tags = {
  Owner = "Aashish"
  Env   = "prod"
}