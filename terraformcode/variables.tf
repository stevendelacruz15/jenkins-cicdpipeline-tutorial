# -------------------------------------------------------------------
# AWS region
# -------------------------------------------------------------------
variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

# -------------------------------------------------------------------
# EC2 instance type
# -------------------------------------------------------------------
variable "instance_type" {
  description = "EC2 instance type for Jenkins"
  type        = string
  default     = "t3.small"
}

# -------------------------------------------------------------------
# Existing EC2 key pair name for SSH access
# -------------------------------------------------------------------
variable "key_pair_name" {
  description = "EC2 Key Pair name"
  default     = "downloaded-keypair"  # Use the key pair name without the .pem extension
}
