variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP Region"
  type        = string
}

variable "zone" {
  description = "GCP Zone"
  type        = string
}

variable "cluster_name" {
  description = "GKE Cluster name"
  type        = string
}

variable "artifact_repo_name" {
  description = "Artifact Registry repository name"
  type        = string
}

variable "artifact_repo_location" {
  description = "Artifact Registry repository location"
  type        = string
}
