output "gke_instance_groups" {
  description = "Instance group URLs for GKE node pools across all zones"
  value       = google_container_node_pool.primary.managed_instance_group_urls
}