provider "aws" {
  region = var.aws_region
}

# Example using the module with existing VPC
module "eks" {
  source = "../.."

  cluster_name       = var.cluster_name
  kubernetes_version = "1.28"
  subnet_ids         = var.subnet_ids

  desired_size = 2
  max_size     = 4
  min_size     = 1

  instance_types = ["t3.medium"]
  capacity_type  = "ON_DEMAND"

  endpoint_private_access = true
  endpoint_public_access  = true

  enable_irsa = true

  tags = {
    Environment = "development"
    Project     = "eks-demo"
    ManagedBy   = "terraform"
  }
}
