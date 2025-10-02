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

# Data source to get network information
data "terraform_remote_state" "network" {
  backend = "gcs"
  config = {
    bucket = var.state_bucket
    prefix = "environments/${var.environment}/networking"
  }
}

module "compute" {
  source = "../../../modules/compute"

  project_id                    = var.project_id
  cluster_name                  = var.cluster_name
  region                        = var.region
  network_name                  = data.terraform_remote_state.network.outputs.vpc_name
  subnetwork_name              = data.terraform_remote_state.network.outputs.subnet_names[0]
  pods_secondary_range_name     = "${var.environment}-subnet-${var.region}-pods"
  services_secondary_range_name = "${var.environment}-subnet-${var.region}-services"

  node_count         = var.node_count
  min_node_count     = var.min_node_count
  max_node_count     = var.max_node_count
  machine_type       = var.machine_type
  disk_size_gb       = var.disk_size_gb
  disk_type          = var.disk_type
  preemptible_nodes  = var.preemptible_nodes
}