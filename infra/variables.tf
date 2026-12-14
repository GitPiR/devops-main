variable "nom_cluster" {
  type        = string
  description = "Nom du cluster kind"
}

variable "version_argocd" {
  type        = string
  description = "Version du chart argo-cd"
}

variable "version_argocd_apps" {
  description = "Version du chart argocd-apps"
  type        = string
}

variable "depot" {
  description = "URL https du dépôt git que lit ArgoCD"
  type        = string
}
