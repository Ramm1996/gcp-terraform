resource "google_container_cluster" "gke" {
  name     = var.gke_cluster_name
  location = var.region

  network    = google_compute_network.vpc.id
  subnetwork = google_compute_subnetwork.gke_subnet.id

  ip_allocation_policy {
    cluster_secondary_range_name  = "gke-pods"
    services_secondary_range_name = "gke-services"
  }

  remove_default_node_pool = true
  initial_node_count       = 1

  node_config {
    # 20GB x 3 zones = 60GB total (well under your 250GB limit)
    disk_size_gb = 30
    disk_type    = "pd-balanced" # Standard HDD uses a different quota than SSD

    tags = ["http-server", "gke-cluster-nodes"]
  }

  # 🔑 ENABLE WORKLOAD IDENTITY
  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }

  private_cluster_config {
    enable_private_nodes    = false
    enable_private_endpoint = false
  }

  deletion_protection = false

}


#workload identity setup
resource "google_service_account" "gke_workload_identity" {
  account_id   = "gke-workload-identity-sa"
  display_name = "GKE Workload Identity Service Account"
}

#attach roles to the service account
resource "google_project_iam_member" "workload_identity_logging" {
  role    = "roles/storage.objectAdmin"
  member  = "serviceAccount:${google_service_account.gke_workload_identity.email}"
  project = var.project_id
}

resource "google_project_iam_member" "workload_identity_secret_access" {
  project = var.project_id
  role    = "roles/secretmanager.secretAccessor"
  member  = "serviceAccount:${google_service_account.gke_workload_identity.email}"
}

#trust relationship between k8s service account and gcp service account
# resource "google_service_account_iam_member" "workload_identity_binding" {
#   service_account_id = google_service_account.gke_workload_identity.name
#   role               = "roles/iam.workloadIdentityUser"

#   # Format: "serviceAccount:[PROJECT_ID].svc.id.goog[[NAMESPACE]/[KSA_NAME]]"
#   member             = "serviceAccount:${var.project_id}.svc.id.goog[default/gke-workload-sa]"
# }

#binding Namespace 'ram1' to use the GKE Workload Identity Service Account

resource "google_service_account_iam_member" "wi_user_ram1" {
  service_account_id = google_service_account.gke_workload_identity.name
  role               = "roles/iam.workloadIdentityUser"
  member             = "serviceAccount:${var.project_id}.svc.id.goog[eso/gke-workload-sa]"
}
#this for cert manager to use the same service account for dns01 challenge
resource "google_service_account" "cert_manager_dns" {
  account_id   = "cert-manager-dns-sa"
  display_name = "cert-manager DNS01 Workload Identity SA"
}
# Grant necessary permissions to the cert-manager service account for DNS management
resource "google_project_iam_member" "wi_cert_dns" {
  project = var.project_id
  role    = "roles/dns.admin"
  member  = "serviceAccount:${google_service_account.cert_manager_dns.email}"
}
# Establish trust relationship for cert-manager to use the DNS service account
resource "google_service_account_iam_member" "wi_cert_manager" {
  service_account_id = google_service_account.cert_manager_dns.name
  role               = "roles/iam.workloadIdentityUser"

  member = "serviceAccount:${var.project_id}.svc.id.goog[cert-manager/cert-manager-sa]"
}
