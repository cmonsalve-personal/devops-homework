terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# Data source to get compute information
data "terraform_remote_state" "compute" {
  backend = "gcs"
  config = {
    bucket = var.state_bucket
    prefix = "environments/${var.environment}/compute"
  }
}

module "load_balancer" {
  source = "../../../modules/load_balancer"

  project_id    = var.project_id
  lb_name       = var.lb_name
  backend_group = var.backend_group

  health_check_port     = var.health_check_port
  health_check_path     = var.health_check_path
  check_interval_sec    = var.check_interval_sec
  timeout_sec           = var.timeout_sec
  healthy_threshold     = var.healthy_threshold
  unhealthy_threshold   = var.unhealthy_threshold

  enable_ssl   = var.enable_ssl
  ssl_domains  = var.ssl_domains
}