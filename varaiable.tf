variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
}

variable "app_subnet_name" {
  description = "The name of the subnet"
  type        = string
}

variable "app_subnet_cidr" {
  description = "The IP range for the subnet"
  type        = string
}

variable "region" {
  description = "The region where the subnet will be created"
  type        = string
}

variable "project_id" {
  description = "The ID of the GCP project"
  type        = string
}

variable "zone" {
  description = "The zone where the VM will be created"
  type        = string
}

variable "instance_type" {
  description = "The machine type of the VM"
  type        = string
}

variable "vm_name" {
  description = "The name of the VM instance"
  type        = string
}


variable "gke_subnet_name" {}
variable "gke_node_cidr" {}
variable "gke_pods_cidr" {}
variable "gke_services_cidr" {}

variable "gke_cluster_name" {}

# variable "gke_instance_groups" {
#   description = "List of GKE instance group manager URLs for load balancer backends"
#   type        = list(string)
#   default     = []
# }

variable "certificate_domains" {
  description = "List of domains for the SSL certificate"
  type        = list(string)
  default     = ["example.com"]
}
