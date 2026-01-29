# 1. Put your existing VM into an Unmanaged Instance Group
resource "google_compute_instance_group" "nginx_ig" {
  name        = "nginx-instance-group"
  description = "Group for existing Nginx VM"
  zone        = var.zone # Must match your VM zone
  instances   = [google_compute_instance.public-vm-1.id]

  named_port {
    name = "http"
    port = 80
  }
}

# 2. Global Health Check
resource "google_compute_health_check" "nginx_hc" {
  name = "nginx-health-check"
  http_health_check {
    port         = 80
    request_path = "/"
  }
}

# 3. Backend Service
resource "google_compute_backend_service" "nginx_backend" {
  name                  = "nginx-backend-service"
  protocol              = "HTTP"
  port_name             = "http"
  load_balancing_scheme = "EXTERNAL"
  health_checks         = [google_compute_health_check.nginx_hc.id]

  backend {
    group = google_compute_instance_group.nginx_ig.id
  }
}

# 4. URL Map (The Load Balancer itself)  #lb
resource "google_compute_url_map" "nginx_lb" {
  name            = "nginx-lb"
  default_service = google_compute_backend_service.nginx_backend.id
}

# 5. Target HTTP Proxy #listener
resource "google_compute_target_http_proxy" "nginx_http_proxy" {
  name    = "nginx-proxy"
  url_map = google_compute_url_map.nginx_lb.id
}

# 6. Global Forwarding Rule (Entry point/IP) #Public IP
resource "google_compute_global_forwarding_rule" "nginx_http_fr" {
  name       = "nginx-forwarding-rule"
  target     = google_compute_target_http_proxy.nginx_http_proxy.id
  port_range = "80"
}

# Output the Load Balancer IP
output "load_balancer_ip" {
  value = google_compute_global_forwarding_rule.nginx_http_fr.ip_address
}
