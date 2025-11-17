resource "aws_eks_cluster" "eks_cluster" {
  name     = "${var.cluster_name}-${var.env}-cluster"
  version  = var.kubernetes_version
  role_arn = var.eks_cluster_role_arn

  vpc_config {
    subnet_ids              = var.subnet_ids
    endpoint_public_access  = var.endpoint_public_access
    endpoint_private_access = var.endpoint_private_access
  }

  access_config {
    authentication_mode = "API_AND_CONFIG_MAP"
  }

  enabled_cluster_log_types = ["api", "audit", "authenticator"]

  tags = merge(
    {
      Name        = "${var.cluster_name}-${var.env}-cluster"
      Environment = var.env
    },
    var.tags
  )
}

resource "aws_eks_fargate_profile" "fargate_profile" {
  cluster_name           = aws_eks_cluster.eks_cluster.name
  fargate_profile_name   = "${var.cluster_name}-${var.env}-fargate"
  pod_execution_role_arn = var.fargate_pod_execution_role_arn
  subnet_ids             = var.fargate_subnet_ids

  selector {
    namespace = var.fargate_namespace
    labels    = var.fargate_labels
  }

  tags = merge(
    {
      Name        = "${var.cluster_name}-${var.env}-fargate"
      Environment = var.env
    },
    var.tags
  )

  depends_on = [aws_eks_cluster.eks_cluster]
}

resource "aws_eks_fargate_profile" "kube_system" {
  cluster_name           = aws_eks_cluster.eks_cluster.name
  fargate_profile_name   = "${var.cluster_name}-${var.env}-kube-system"
  pod_execution_role_arn = var.fargate_pod_execution_role_arn
  subnet_ids             = var.fargate_subnet_ids

  selector {
    namespace = "kube-system"
  }

  tags = merge(
    {
      Name        = "${var.cluster_name}-${var.env}-kube-system"
      Environment = var.env
    },
    var.tags
  )

  depends_on = [aws_eks_cluster.eks_cluster]
}

data "tls_certificate" "cluster" {
  url = aws_eks_cluster.eks_cluster.identity[0].oidc[0].issuer
}

resource "aws_iam_openid_connect_provider" "cluster" {
  client_id_list  = ["sts.amazonaws.com"]
  thumbprint_list = [data.tls_certificate.cluster.certificates[0].sha1_fingerprint]
  url             = aws_eks_cluster.eks_cluster.identity[0].oidc[0].issuer

  tags = merge(
    {
      Name = "${var.cluster_name}-${var.env}-oidc"
    },
    var.tags
  )
}

resource "aws_eks_access_entry" "github_actions" {
  count         = var.github_actions_role_arn != "" ? 1 : 0
  cluster_name  = aws_eks_cluster.eks_cluster.name
  principal_arn = var.github_actions_role_arn
  type          = "STANDARD"
}

resource "aws_eks_access_policy_association" "github_actions_admin" {
  count         = var.github_actions_role_arn != "" ? 1 : 0
  cluster_name  = aws_eks_cluster.eks_cluster.name
  principal_arn = var.github_actions_role_arn
  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

  access_scope {
    type = "cluster"
  }

  depends_on = [aws_eks_access_entry.github_actions]
}

resource "aws_eks_access_entry" "admin_users" {
  count         = length(var.admin_user_arns)
  cluster_name  = aws_eks_cluster.eks_cluster.name
  principal_arn = var.admin_user_arns[count.index]
  type          = "STANDARD"
}

resource "aws_eks_access_policy_association" "admin_users" {
  count         = length(var.admin_user_arns)
  cluster_name  = aws_eks_cluster.eks_cluster.name
  principal_arn = var.admin_user_arns[count.index]
  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

  access_scope {
    type = "cluster"
  }

  depends_on = [aws_eks_access_entry.admin_users]
}