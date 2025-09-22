# EKS Cluster Role
resource "aws_iam_role" "eks_cluster" {
  name               = "${var.environment}-eks-cluster-role"
  assume_role_policy = data.aws_iam_policy_document.assume_role_eks.json
  tags               = var.tags
}

resource "aws_iam_role_policy_attachment" "eks_cluster_policy" {
  role       = aws_iam_role.eks_cluster.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}

# Fargate Pod Execution Role
resource "aws_iam_role" "fargate_pod_execution" {
  name               = "${var.environment}-eks-fargate-pod-execution-role"
  assume_role_policy = data.aws_iam_policy_document.assume_role_fargate.json
  tags               = var.tags
}

resource "aws_iam_role_policy_attachment" "fargate_pod_execution" {
  role       = aws_iam_role.fargate_pod_execution.name
  policy_arn = data.aws_iam_policy.eks_fargate_pod_execution.arn
}

# EMR Execution Role
resource "aws_iam_role" "emr_execution" {
  name               = "${var.environment}-emr-execution-role"
  assume_role_policy = data.aws_iam_policy_document.assume_role_emr.json
  tags               = var.tags
}

resource "aws_iam_role_policy_attachment" "emr_execution_s3" {
  role       = aws_iam_role.emr_execution.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}

resource "aws_iam_role_policy_attachment" "emr_execution_ec2" {
  role       = aws_iam_role.emr_execution.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2FullAccess"
}

resource "aws_iam_role_policy_attachment" "emr_execution_eks" {
  role       = aws_iam_role.emr_execution.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}

# Job Execution Role
resource "aws_iam_role" "job_execution" {
  name               = "${var.environment}-emr-job-execution-role"
  assume_role_policy = data.aws_iam_policy_document.assume_role_emr.json
  tags               = var.tags
}

resource "aws_iam_policy" "job_execution" {
  name        = "${var.environment}-emr-job-execution-policy"
  description = "Policy for EMR job execution"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:ListBucket",
          "s3:DeleteObject"
        ]
        Resource = [
          "arn:aws:s3:::your-data-bucket",
          "arn:aws:s3:::your-data-bucket/*"
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "logs:DescribeLogGroups",
          "logs:DescribeLogStreams"
        ]
        Resource = "arn:aws:logs:*:*:*"
      },
      {
        Effect = "Allow"
        Action = [
          "eks:DescribeCluster"
        ]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "job_execution" {
  role       = aws_iam_role.job_execution.name
  policy_arn = aws_iam_policy.job_execution.arn
}
