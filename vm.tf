# resource "google_compute_instance" "public-vm-1" {
#   name         = var.vm_name
#   machine_type = var.instance_type
#   zone         = var.zone
#   tags         = ["http-server", "ssh-server"]

#   boot_disk {
#     initialize_params {
#       image = "debian-cloud/debian-12"
#     }
#   }

#   network_interface {
#     network    = "my-test-vpc"
#     subnetwork = "my-test-subnet"

#     access_config {
#       // Ephemeral IP #to assign a public IP
#     }
#   }

#   metadata = {
#     #   enable-oslogin = "FALSE"
#     ssh-keys = "admin:${chomp(file("C:/Users/matta/.ssh/gcp_vm.pub"))}"
#   }

#   metadata_startup_script = file("nginx.sh")

#   #Explicit dependency
#   depends_on = [google_compute_subnetwork.subnet]

# }

# output "vm_pub_ip" {
#   value = google_compute_instance.public-vm-1.network_interface.0.access_config.0.nat_ip
# }