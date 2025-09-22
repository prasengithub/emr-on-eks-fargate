module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 19.0"

  cluster_name                    = var.cluster_name
  cluster_version                 = var.eks_version
  cluster_endpoint_public_access  = var.endpoint_public_access
  cluster_endpoint_private_access = var.endpoint_private_access
  
  # Use existing VPC and subnets
  vpc_id     = var.vpc_id
  subnet_ids = var.eks_private_subnet_ids

  # Use existing security groups
  cluster_security_group_id = var.cluster_security_group_id
  
  # Enable cluster encryption
  /*
  cluster_encryption_config = [{
    provider_key_arn = aws_kms_key.eks.arn
    resources        = ["secrets"]
  }]
*/
  cluster_addons = {
    /*
    coredns = {
      most_recent = true
    }
    */
    kube-proxy = {
      most_recent = true
    }
    vpc-cni = {
      most_recent = true
    }
  }

  # Fargate only - no managed node groups
  fargate_profiles = {
    emr_profile = {
      name = "emr-fargate-profile"
      selectors = [
        for namespace in var.emr_namespaces : {
          namespace = namespace
        }
      ]
      subnet_ids = var.private_subnet_ids
    }
  }

  # IAM configuration
  create_iam_role = false
  iam_role_arn    = aws_iam_role.eks_cluster.arn

  tags = var.tags
}

/*
# KMS Key for EKS encryption
resource "aws_kms_key" "eks" {
  description             = "EKS Cluster Encryption Key"
  deletion_window_in_days = 10
  enable_key_rotation     = true
  tags                    = var.tags
}
*/
# Fargate Profiles for each namespace
resource "aws_eks_fargate_profile" "emr" {
  for_each = toset(var.emr_namespaces)

  cluster_name           = module.eks.cluster_name
  fargate_profile_name   = "${var.environment}-emr-${each.value}-profile"
  pod_execution_role_arn = aws_iam_role.fargate_pod_execution.arn
  subnet_ids             = var.private_subnet_ids

  selector {
    namespace = each.value
  }

  tags = var.tags

  depends_on = [module.eks]
}

# Kubernetes namespaces for EMR
resource "kubernetes_namespace" "emr_namespaces" {
  for_each = toset(var.emr_namespaces)

  metadata {
    name = each.value
    labels = {
      name = each.value
    }
  }

  depends_on = [
    module.eks,
    aws_vpc_endpoint.eks
  ]
}
