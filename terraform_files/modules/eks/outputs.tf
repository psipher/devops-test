output "cluster_id" {
  description = "Cluster ID"
  value       = aws_eks_cluster.eks_cluster.id
}

output "cluster_arn" {
  description = "Cluster ARN"
  value       = aws_eks_cluster.eks_cluster.arn
}

output "cluster_endpoint" {
  description = "Cluster endpoint"
  value       = aws_eks_cluster.eks_cluster.endpoint
}

output "cluster_security_group_id" {
  description = "Cluster security group"
  value       = aws_eks_cluster.eks_cluster.vpc_config[0].cluster_security_group_id
}

output "cluster_name" {
  description = "Cluster name"
  value       = aws_eks_cluster.eks_cluster.name
}

output "cluster_version" {
  description = "Kubernetes version"
  value       = aws_eks_cluster.eks_cluster.version
}

output "fargate_profile_id" {
  description = "Fargate profile ID"
  value       = aws_eks_fargate_profile.fargate_profile.id
}

output "fargate_profile_arn" {
  description = "Fargate profile ARN"
  value       = aws_eks_fargate_profile.fargate_profile.arn
}

output "fargate_profile_status" {
  description = "Fargate profile status"
  value       = aws_eks_fargate_profile.fargate_profile.status
}

output "cluster_oidc_issuer_url" {
  description = "OIDC issuer URL"
  value       = aws_eks_cluster.eks_cluster.identity[0].oidc[0].issuer
}

output "oidc_provider_arn" {
  description = "OIDC provider ARN"
  value       = aws_iam_openid_connect_provider.cluster.arn
}