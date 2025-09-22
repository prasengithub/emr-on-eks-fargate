variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-west-2"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}


variable "vpc_id" {
  description = "Existing VPC ID"
  type        = string
}

variable "private_subnet_ids" {
  description = "List of existing private subnet IDs for EKS"
  type        = list(string)
}

variable "eks_private_subnet_ids" {
  description = "List of existing private subnet IDs for EKS"
  type        = list(string)
}


variable "cluster_name" {
  description = "cluster name"
  type        = string
  default = ""
}

variable "emr_virtual_cluster_name" {
  description = "cluster name"
  type        = string
  default = ""
}

variable "emr_namespaces" {
  description = "List of namespaces for EMR workloads"
  type        = list(string)
  default     = ["default", "spark", "emr"]
}

variable "eks_version" {
  description = "EKS cluster version"
  type        = string
  default     = "1.31"
}

variable "emr_release_label" {
  description = "EMR release label"
  type        = string
  default     = "emr-6.15.0-latest"
}

variable "cluster_security_group_id" {
  description = "Existing security group ID for EKS cluster"
  type        = string
}

variable "node_security_group_id" {
  description = "Existing security group ID for nodes (optional)"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Additional tags"
  type        = map(string)
  default     = {}
}

/*
variable "enable_private_access" {
  description = "Enable private API server access"
  type        = bool
  default     = true
}

variable "enable_public_access" {
  description = "Enable public API server access"
  type        = bool
  default     = true
}
*/
variable "endpoint_private_access" {
  description = "Enable private API server endpoint"
  type        = bool
  default     = true
}

variable "endpoint_public_access" {
  description = "Enable public API server endpoint"
  type        = bool
  default     = false
}
