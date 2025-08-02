variable "cluster_name" {
  type        = string
  description = "Name of the EKS cluster where the Amazon EBS CSI Driver addon will be installed."
}

variable "region" {
  type        = string
  description = "AWS region where the EKS cluster and EBS CSI Driver addon will be deployed (e.g., us-west-2)."
}
