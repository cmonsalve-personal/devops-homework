terraform {
  backend "gcs" {
    bucket  = "your-terraform-state-bucket"
    prefix  = "environments/stg/networking"
  }
}