# 1. Named Port - Standardizing to Nginx Host Network Ports
resource "google_compute_instance_group_named_port" "gke_ig_named_port" {
  for_each = tomap({
    for url in google_container_node_pool.primary.managed_instance_group_urls :
    regex("instanceGroups/([^/]+)", url)[0] => url
  })

  group      = each.value
  zone       = regex("zones/([^/]+)/", each.value)[0]
  name       = "tcp-port"
  port       = 10443 # Nginx hostNetwork listens here
  depends_on = [google_container_node_pool.primary, google_container_cluster.gke]
}

# 2. TCP Health Check (Checking if Nginx is alive)
resource "google_compute_health_check" "gke_ig_health_check" {
  name = "gke-ig-health-check"

  tcp_health_check {
    port = 10443
  }

  check_interval_sec  = 10
  timeout_sec         = 5
  healthy_threshold   = 2
  unhealthy_threshold = 3
}

# 3. Backend Service (Protocol set to TCP for Passthrough)
resource "google_compute_backend_service" "be_gke_ig" {
  name                  = "gke-ig-backend-service"
  protocol              = "TCP"
  port_name             = "tcp-port"
  load_balancing_scheme = "EXTERNAL"
  health_checks         = [google_compute_health_check.gke_ig_health_check.id]

  dynamic "backend" {
    for_each = google_container_node_pool.primary.managed_instance_group_urls
    content {
      group          = backend.value
      balancing_mode = "UTILIZATION"
    }
  }
}

# 4. Target TCP Proxy (Does NOT require SSL certificates)
resource "google_compute_target_tcp_proxy" "gke_ig_tcp_proxy" {
  name            = "gke-ig-tcp-proxy"
  backend_service = google_compute_backend_service.be_gke_ig.id
}

# 5. Forwarding Rule for HTTPS (Port 443)
resource "google_compute_global_forwarding_rule" "forwarding_rule_443" {
  name                  = "gke-ig-443-forwarding-rule"
  target                = google_compute_target_tcp_proxy.gke_ig_tcp_proxy.id
  port_range            = "443"
  ip_protocol           = "TCP"
  load_balancing_scheme = "EXTERNAL"
  ip_address            = google_compute_global_address.default.address
}

# # 6. Forwarding Rule for HTTP (Port 80) - REQUIRED for Cert-Manager Challenges
# resource "google_compute_global_forwarding_rule" "forwarding_rule_80" {
#   name                  = "gke-ig-80-forwarding-rule"
#   target                = google_compute_target_tcp_proxy.gke_ig_tcp_proxy.id
#   port_range            = "80"
#   ip_protocol           = "TCP"
#   load_balancing_scheme = "EXTERNAL"
#   ip_address            = google_compute_global_address.default.address
# }

# 7. Static Global IP
resource "google_compute_global_address" "default" {
  name = "gke-static-ip"
}

output "load_balancer_ip" {
    value = google_compute_global_forwarding_rule.forwarding_rule_443.ip_address  
}