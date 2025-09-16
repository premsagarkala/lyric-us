terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
  required_version = ">= 1.3.0"
}

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

resource "google_artifact_registry_repository" "app_repo" {
  repository_id = var.artifact_repo_name
  format        = "DOCKER"
  location      = var.artifact_repo_location
}

resource "kubernetes_deployment" "app" {
  metadata {
    name = "lyric-app"
    labels = {
      app = "lyric-app"
    }
  }

  spec {
    replicas = 2

    selector {
      match_labels = {
        app = "lyric-app"
      }
    }

    template {
      metadata {
        labels = {
          app = "lyric-app"
        }
      }

      spec {
        container {
          image = "${google_artifact_registry_repository.app_repo.repository_url}/lyric-app:latest"
          name  = "lyric-container"
          port {
            container_port = 8080
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "app_service" {
  metadata {
    name = "lyric-service"
  }

  spec {
    selector = {
      app = kubernetes_deployment.app.metadata[0].labels.app
    }

    port {
      port        = 80
      target_port = 8080
    }

    type = "LoadBalancer"
  }
}
