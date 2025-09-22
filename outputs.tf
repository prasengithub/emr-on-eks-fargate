output "eks_cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "EKS cluster endpoint"
  value       = module.eks.cluster_endpoint
}

output "virtual_cluster_id" {
  description = "EMR Virtual Cluster ID"
  value       = aws_emrcontainers_virtual_cluster.this.id
}

output "emr_execution_role_arn" {
  description = "EMR execution role ARN"
  value       = aws_iam_role.emr_execution.arn
}

output "job_execution_role_arn" {
  description = "Job execution role ARN"
  value       = aws_iam_role.job_execution.arn
}

output "fargate_profile_names" {
  description = "Fargate profile names"
  value       = [for profile in aws_eks_fargate_profile.emr : profile.fargate_profile_name]
}

output "kubeconfig_update_command" {
  description = "Command to update kubeconfig for private cluster"
  value       = "aws eks update-kubeconfig --name ${module.eks.cluster_name} --region ${var.region} --alias ${module.eks.cluster_name}"
}

