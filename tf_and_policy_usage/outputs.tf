output "bucket_name" { value = module.infra.s3_bucket_name }

output "instance_id" { value = module.infra.ec2_instance_id }

output "instance_ip" { value = module.infra.ec2_public_ip }