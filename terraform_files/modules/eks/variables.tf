variable "env" {
  description = "Environment name"
  type        = string
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "app"
}

variable "kubernetes_version" {
  description = "Kubernetes version"
  type        = string
  default     = "1.32"
}

variable "subnet_ids" {
  description = "Subnet IDs"
  type        = list(string)
}

variable "eks_cluster_role_arn" {
  description = "EKS cluster role ARN"
  type        = string
}

variable "endpoint_public_access" {
  description = "Enable public API access"
  type        = bool
  default     = false
}

variable "endpoint_private_access" {
  description = "Enable private API access"
  type        = bool
  default     = true
}

variable "fargate_pod_execution_role_arn" {
  description = "Fargate execution role ARN"
  type        = string
}

variable "fargate_subnet_ids" {
  description = "Fargate subnet IDs"
  type        = list(string)
}

variable "fargate_namespace" {
  description = "Fargate namespace"
  type        = string
  default     = "default"
}

variable "fargate_labels" {
  description = "Fargate pod labels"
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}

variable "github_actions_role_arn" {
  description = "GitHub Actions IAM role ARN"
  type        = string
  default     = ""
}

variable "admin_user_arns" {
  description = "Additional IAM user ARNs for cluster admin access"
  type        = list(string)
  default     = []
}