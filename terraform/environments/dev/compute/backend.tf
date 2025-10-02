terraform {
  required_version = "~> 1.12"
  backend "remote" {
    hostname     = "app.terraform.io"
    organization = "DevopsHomework"

    workspaces {
      name = "compute-dev"
    }
  }
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.0.1"
    }
  }
}