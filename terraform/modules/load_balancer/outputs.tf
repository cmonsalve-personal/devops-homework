output "lb_ip_address" {
  description = "IP address of the load balancer"
  value       = google_compute_global_address.lb_ip.address
}

output "lb_ip_name" {
  description = "Name of the load balancer IP"
  value       = google_compute_global_address.lb_ip.name
}

output "health_check_id" {
  description = "ID of the health check"
  value       = google_compute_health_check.health_check.id
}

output "backend_service_id" {
  description = "ID of the backend service"
  value       = google_compute_backend_service.backend_service.id
}

output "url_map_id" {
  description = "ID of the URL map"
  value       = google_compute_url_map.url_map.id
}

output "http_proxy_id" {
  description = "ID of the HTTP proxy"
  value       = google_compute_target_http_proxy.http_proxy.id
}

output "https_proxy_id" {
  description = "ID of the HTTPS proxy (if enabled)"
  value       = var.enable_ssl ? google_compute_target_https_proxy.https_proxy[0].id : null
}

output "ssl_certificate_id" {
  description = "ID of the SSL certificate (if enabled)"
  value       = var.enable_ssl ? google_compute_managed_ssl_certificate.ssl_cert[0].id : null
}