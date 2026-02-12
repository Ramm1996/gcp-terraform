project_id        = "my-levelup-project-485503"
region            = "us-central1"
zone              = "us-central1-a"
vpc_name          = "my-test-vpc"
app_subnet_cidr   = "10.10.0.0/24"
app_subnet_name   = "app-subnet"
gke_subnet_name   = "gke-subnet"
gke_node_cidr     = "10.20.0.0/24"
gke_pods_cidr     = "10.30.0.0/16"
gke_services_cidr = "10.40.0.0/20"

gke_cluster_name = "my-gke-cluster"

instance_type       = "n4-standard-4"
vm_name             = "public-vm-1"
certificate_domains = ["raman-img.ramantek.shop"]