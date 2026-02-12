# VPC
resource "google_compute_network" "vpc" {
  name                    = var.vpc_name
  auto_create_subnetworks = "false"
}

# Subnet
resource "google_compute_subnetwork" "app-subnet" {
  name          = var.app_subnet_name
  region        = var.region
  network       = google_compute_network.vpc.name
  ip_cidr_range = var.app_subnet_cidr
}

resource "google_compute_subnetwork" "gke_subnet" {
  name          = var.gke_subnet_name
  region        = var.region
  network       = google_compute_network.vpc.id
  ip_cidr_range = var.gke_node_cidr

  secondary_ip_range {
    range_name    = "gke-pods"
    ip_cidr_range = var.gke_pods_cidr
  }

  secondary_ip_range {
    range_name    = "gke-services"
    ip_cidr_range = var.gke_services_cidr
  }
}
