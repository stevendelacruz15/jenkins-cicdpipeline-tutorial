############################################
# Availability Zones (latest from region)
############################################
data "aws_availability_zones" "azs" {
  state = "available"
}

############################################
# VPC (latest terraform-aws-vpc module)
############################################
module "myapp-vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name = "myapp-vpc"
  cidr = var.vpc_cidr_block

  azs             = data.aws_availability_zones.azs.names
  private_subnets = var.private_subnet_cidr_blocks
  public_subnets  = var.public_subnet_cidr_blocks

  ##########################################
  # Networking
  ##########################################
  enable_nat_gateway   = true
  single_nat_gateway   = true
  enable_dns_hostnames = true

  ##########################################
  # EKS-required tags
  ##########################################
  tags = {
    "kubernetes.io/cluster/myapp_eks_cluster" = "shared"
  }

  public_subnet_tags = {
    "kubernetes.io/cluster/myapp_eks_cluster" = "shared"
    "kubernetes.io/role/elb"                  = 1
  }

  private_subnet_tags = {
    "kubernetes.io/cluster/myapp_eks_cluster" = "shared"
    "kubernetes.io/role/internal-elb"         = 1
  }
}
