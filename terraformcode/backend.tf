# -------------------------------------------------------------------
# Terraform backend configuration
# Stores Terraform state securely in an S3 bucket
# -------------------------------------------------------------------
terraform {
  backend "s3" {
    bucket         = "terraform-backend-jenkins-pipeline-sdc123"
    key            = "jenkins/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
  }
}
