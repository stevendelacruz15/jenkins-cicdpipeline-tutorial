module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  ################################
  # Cluster
  ################################
  cluster_name = "myapp_eks_cluster"
  # cluster_version = "1.27"

  # Omit cluster_version → module + AWS use latest supported EKS version
  cluster_endpoint_public_access = true

  ################################
  # Networking
  ################################
  vpc_id     = module.myapp-vpc.vpc_id
  subnet_ids = module.myapp-vpc.private_subnets

  ################################
  # Managed Node Groups
  ################################
  eks_managed_node_groups = {
    default = {
      min_size     = 1
      max_size     = 3
      desired_size = 2

      instance_types = ["t3.small"]
      capacity_type  = "ON_DEMAND"
    }
  }

  ################################
  # Tags
  ################################
  tags = {
    environment = "development"
    application = "myapp"
  }
}
