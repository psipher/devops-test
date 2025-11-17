output "eks_cluster_role_arn" {
  description = "Cluster role ARN"
  value       = aws_iam_role.clusterrole.arn
}

output "eks_cluster_role_name" {
  description = "Cluster role name"
  value       = aws_iam_role.clusterrole.name
}

output "fargate_role_arn" {
  description = "Fargate role ARN"
  value       = aws_iam_role.fargaterole.arn
}

output "fargate_role_name" {
  description = "Fargate role name"
  value       = aws_iam_role.fargaterole.name
}