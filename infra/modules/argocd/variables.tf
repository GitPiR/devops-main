variable "version_chart" {
  description = "Version du chart argo-cd"
  type        = string
}

variable "version_chart_apps" {
  description = "Version du chart argocd-apps"
  type        = string
}

variable "depot" {
  description = "URL https du dépôt git que lit ArgoCD"
  type        = string
}
