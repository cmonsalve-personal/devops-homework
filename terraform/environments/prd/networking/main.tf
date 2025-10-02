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

module "network" {
  source = "../../../modules/network"

  project_id = var.project_id
  vpc_name   = var.vpc_name

  subnets = [
    {
      name          = "${var.environment}-subnet-${var.region}"
      cidr          = var.subnet_cidr
      region        = var.region
      pods_cidr     = var.pods_cidr
      services_cidr = var.services_cidr
    }
  ]

  internal_cidr_ranges = var.internal_cidr_ranges
}