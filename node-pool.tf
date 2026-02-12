resource "google_service_account" "gke_nodes" {
  account_id   = "gke-node-sa"
  display_name = "GKE Node Service Account"
}

resource "google_project_iam_member" "gke_node_logs" {
  role    = "roles/logging.logWriter"
  member  = "serviceAccount:${google_service_account.gke_nodes.email}"
  project = var.project_id
}

resource "google_project_iam_member" "gke_node_metrics" {
  role    = "roles/monitoring.metricWriter"
  member  = "serviceAccount:${google_service_account.gke_nodes.email}"
  project = var.project_id
}
#####
resource "google_container_node_pool" "primary" {
  name     = "primary-node-pool"
  cluster  = google_container_cluster.gke.name
  location = var.region

  node_count = 1

  autoscaling {
    min_node_count = 1
    max_node_count = 3
  }


  node_config {
    machine_type    = "e2-standard-2"
    disk_size_gb    = 30
    disk_type       = "pd-balanced"
    service_account = google_service_account.gke_nodes.email

    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]

    labels = {
      role = "app"
    }
    # 🔑 THIS IS THE CRITICAL LINE
    workload_metadata_config {
      mode = "GKE_METADATA"
    }

    tags = ["http-server", "gke-cluster-nodes"]
  }
}

