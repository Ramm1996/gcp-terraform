# 1. Reference your manually created zone
data "google_dns_managed_zone" "ramantek_zone" {
  name = "ramantek" # This matches the 'Zone name' in your screenshot
}

# 2. Create a DNS A Record pointing to the Load Balancer's IP
resource "google_dns_record_set" "lb_a_record" {
  name         = "gketest.ramantek.shop." # Must end with a dot
  type         = "A"
  ttl          = 300
  managed_zone = data.google_dns_managed_zone.ramantek_zone.name
  rrdatas      = [google_compute_global_forwarding_rule.forwarding_rule_443.ip_address]
}
# 2. Create a DNS A Record pointing to the Load Balancer's IP
resource "google_dns_record_set" "lb_b_record" {
  name         = "har-img.ramantek.shop." # Must end with a dot
  type         = "A"
  ttl          = 300
  managed_zone = data.google_dns_managed_zone.ramantek_zone.name
  rrdatas      = [google_compute_global_forwarding_rule.forwarding_rule_443.ip_address]
}
resource "google_dns_record_set" "lb_c_record" {
  name         = "raman-img.ramantek.shop." # Must end with a dot
  type         = "A"
  ttl          = 300
  managed_zone = data.google_dns_managed_zone.ramantek_zone.name
  rrdatas      = [google_compute_global_forwarding_rule.forwarding_rule_443.ip_address]
}