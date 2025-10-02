variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "region" {
  description = "GCP region for resources"
  type        = string
  default     = "us-central1"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "stg"
}

variable "state_bucket" {
  description = "GCS bucket for Terraform state"
  type        = string
  default     = "your-terraform-state-bucket"
}

variable "lb_name" {
  description = "Name of the load balancer"
  type        = string
  default     = "stg-lb"
}

variable "backend_group" {
  description = "Backend group for the load balancer"
  type        = string
  # This would typically be set to the instance group from GKE
  default     = ""
}

variable "health_check_port" {
  description = "Port for health check"
  type        = number
  default     = 80
}

variable "health_check_path" {
  description = "Path for health check"
  type        = string
  default     = "/"
}

variable "check_interval_sec" {
  description = "How often to perform health checks (in seconds)"
  type        = number
  default     = 30
}

variable "timeout_sec" {
  description = "Timeout for health checks (in seconds)"
  type        = number
  default     = 5
}

variable "healthy_threshold" {
  description = "Number of consecutive successful health checks required"
  type        = number
  default     = 2
}

variable "unhealthy_threshold" {
  description = "Number of consecutive failed health checks required"
  type        = number
  default     = 3
}

variable "enable_ssl" {
  description = "Whether to enable SSL/HTTPS"
  type        = bool
  default     = false
}

variable "ssl_domains" {
  description = "List of domains for SSL certificate"
  type        = list(string)
  default     = []
}