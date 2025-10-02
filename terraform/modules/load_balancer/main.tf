# Load Balancer Module - Creates HTTP(S) Load Balancer

resource "google_compute_global_address" "lb_ip" {
  name    = "${var.lb_name}-ip"
  project = var.project_id
}

resource "google_compute_health_check" "health_check" {
  name    = "${var.lb_name}-health-check"
  project = var.project_id

  http_health_check {
    port         = var.health_check_port
    request_path = var.health_check_path
  }

  check_interval_sec  = var.check_interval_sec
  timeout_sec         = var.timeout_sec
  healthy_threshold   = var.healthy_threshold
  unhealthy_threshold = var.unhealthy_threshold
}

resource "google_compute_backend_service" "backend_service" {
  name        = "${var.lb_name}-backend"
  protocol    = "HTTP"
  port_name   = "http"
  timeout_sec = 30
  project     = var.project_id

  health_checks = [google_compute_health_check.health_check.id]

  backend {
    group           = var.backend_group
    balancing_mode  = "UTILIZATION"
    capacity_scaler = 1.0
  }
}

resource "google_compute_url_map" "url_map" {
  name            = "${var.lb_name}-url-map"
  project         = var.project_id
  default_service = google_compute_backend_service.backend_service.id
}

resource "google_compute_target_http_proxy" "http_proxy" {
  name    = "${var.lb_name}-http-proxy"
  project = var.project_id
  url_map = google_compute_url_map.url_map.id
}

resource "google_compute_global_forwarding_rule" "forwarding_rule" {
  name       = "${var.lb_name}-forwarding-rule"
  project    = var.project_id
  target     = google_compute_target_http_proxy.http_proxy.id
  port_range = "80"
  ip_address = google_compute_global_address.lb_ip.address
}

# Optional HTTPS configuration
resource "google_compute_managed_ssl_certificate" "ssl_cert" {
  count   = var.enable_ssl ? 1 : 0
  name    = "${var.lb_name}-ssl-cert"
  project = var.project_id

  managed {
    domains = var.ssl_domains
  }
}

resource "google_compute_target_https_proxy" "https_proxy" {
  count           = var.enable_ssl ? 1 : 0
  name            = "${var.lb_name}-https-proxy"
  project         = var.project_id
  url_map         = google_compute_url_map.url_map.id
  ssl_certificates = [google_compute_managed_ssl_certificate.ssl_cert[0].id]
}

resource "google_compute_global_forwarding_rule" "https_forwarding_rule" {
  count      = var.enable_ssl ? 1 : 0
  name       = "${var.lb_name}-https-forwarding-rule"
  project    = var.project_id
  target     = google_compute_target_https_proxy.https_proxy[0].id
  port_range = "443"
  ip_address = google_compute_global_address.lb_ip.address
}