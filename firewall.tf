resource "google_compute_firewall" "http_ingress" {
  name    = "raman-http"
  network = google_compute_network.vpc.name

  allow {
    protocol = "icmp"
  }

  allow {
    protocol = "tcp"
    ports    = ["80", "443"]
  }
  target_tags   = ["http-server"]
  source_ranges = ["0.0.0.0/0"]
}


resource "google_compute_firewall" "ingress_ssh" {
  name    = "raman-ssh"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
  target_tags   = ["ssh-server"]
  source_ranges = ["0.0.0.0/0"]
}