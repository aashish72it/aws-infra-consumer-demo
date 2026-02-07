locals {
  chosen_instance_type = var.make_noncompliant ? "t2.nano" : var.ec2_instance_type
}

module "infra" {
  source  = "aashish72it/infra/aws"
  version = "0.1.1"

  # S3 (kept compliant to pass S3 policies)
  s3_bucket_name = var.s3_bucket_name
  s3_versioning  = true
  s3_encryption  = { type = "SSE-S3" }
  s3_public_access_block = {
    block_public_acls       = true
    block_public_policy     = true
    ignore_public_acls      = true
    restrict_public_buckets = true
  }
  s3_object_ownership = "BucketOwnerEnforced"

  # EC2
  ec2_name          = var.ec2_name
  ec2_ami_id        = var.ec2_ami_id
  ec2_instance_type = local.chosen_instance_type
  subnet_id         = var.subnet_id
  sg_ids            = var.sg_ids

  tags = var.tags
}