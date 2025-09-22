# VPC Endpoint for EKS API (MUST be created before EKS cluster)
resource "aws_vpc_endpoint" "eks" {
  vpc_id              = var.vpc_id
  service_name        = "com.amazonaws.${var.region}.eks"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  subnet_ids          = var.eks_private_subnet_ids

  security_group_ids = [var.cluster_security_group_id]

  tags = merge(var.tags, {
    Name = "${var.environment}-eks-vpc-endpoint"
  })
}

# Other VPC endpoints...
resource "aws_vpc_endpoint" "ecr_dkr" {
  vpc_id              = var.vpc_id
  service_name        = "com.amazonaws.${var.region}.ecr.dkr"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  subnet_ids          = var.eks_private_subnet_ids
  security_group_ids  = [var.cluster_security_group_id]

  tags = merge(var.tags, {
    Name = "${var.environment}-ecr-dkr-vpc-endpoint"
  })
}

resource "aws_vpc_endpoint" "ecr_api" {
  vpc_id              = var.vpc_id
  service_name        = "com.amazonaws.${var.region}.ecr.api"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  subnet_ids          = var.eks_private_subnet_ids
  security_group_ids  = [var.cluster_security_group_id]

  tags = merge(var.tags, {
    Name = "${var.environment}-ecr-api-vpc-endpoint"
  })
}

resource "aws_vpc_endpoint" "s3" {
  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.${var.region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [data.aws_vpc.existing.main_route_table_id]

  tags = merge(var.tags, {
    Name = "${var.environment}-s3-vpc-endpoint"
  })
}
