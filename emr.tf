# EMR Virtual Cluster
resource "aws_emrcontainers_virtual_cluster" "this" {
  name = var.emr_virtual_cluster_name

  container_provider {
    id   = module.eks.cluster_name
    type = "EKS"

    info {
      eks_info {
        namespace = "default"
      }
    }
  }

  tags = var.tags

  depends_on = [module.eks, kubernetes_namespace.emr_namespaces]
}
