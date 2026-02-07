variable "s3_bucket_name" {
  type        = string
  description = "Globally unique bucket name"
}

variable "subnet_id" {
  type        = string
  description = "Subnet ID for EC2 instance"
}

variable "sg_ids" {
  type        = list(string)
  description = "Security group IDs for EC2"
}

variable "ec2_ami_id" {
  type        = string
  description = "AMI ID for EC2 instance"
  default     = ""
}

variable "ec2_instance_type" {
  type        = string
  description = "EC2 instance type (policy may restrict this)"
  default     = "t3.micro"
}

variable "make_noncompliant" {
  description = "If true, intentionally violate policies (e.g., disallowed instance type)"
  type        = bool
  default     = false
}

variable "ec2_name" {
  type        = string
  description = "EC2 instance Name"
}

variable "tags" {
  type        = map(string)
  description = "Standard tags your policy may require (Owner, Env, etc.)"
  default = {
    Owner = "platform"
    Env   = "prod"
  }
}

variable "aws_region" {
  type        = string
  description = "AWS region"
  default     = "us-east-1"
}

variable "role_arn" {
  type        = string
  description = "IAM Role ARN Terraform will assume in TFC"
}