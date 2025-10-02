variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "vpc_name" {
  description = "Name of the VPC network"
  type        = string
}

variable "subnets" {
  description = "List of subnets to create"
  type = list(object({
    name          = string
    cidr          = string
    region        = string
    pods_cidr     = string
    services_cidr = string
  }))
}

variable "internal_cidr_ranges" {
  description = "List of internal CIDR ranges for firewall rules"
  type        = list(string)
  default     = ["10.0.0.0/8", "172.16.0.0/12", "192.168.0.0/16"]
}