terraform {
  backend "gcs" {
    bucket  = "your-terraform-state-bucket"
    prefix  = "environments/prd/load_balancer"
  }
}