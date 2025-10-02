output "vpc_name" {
  description = "The name of the VPC network"
  value       = google_compute_network.vpc.name
}

output "vpc_id" {
  description = "The ID of the VPC network"
  value       = google_compute_network.vpc.id
}

output "vpc_self_link" {
  description = "The self link of the VPC network"
  value       = google_compute_network.vpc.self_link
}

output "subnets" {
  description = "The created subnets"
  value = {
    for subnet in google_compute_subnetwork.subnet :
    subnet.name => {
      name              = subnet.name
      id                = subnet.id
      self_link         = subnet.self_link
      ip_cidr_range     = subnet.ip_cidr_range
      region            = subnet.region
      secondary_ranges  = subnet.secondary_ip_range
    }
  }
}

output "subnet_names" {
  description = "List of subnet names"
  value       = [for subnet in google_compute_subnetwork.subnet : subnet.name]
}

output "subnet_self_links" {
  description = "List of subnet self links"
  value       = [for subnet in google_compute_subnetwork.subnet : subnet.self_link]
}