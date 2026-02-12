# # 1. The Main VM Instance (Updated to RHEL)
# resource "google_compute_instance" "rhel-vm-1" {
#   name         = var.vm_name
#   machine_type = var.instance_type
#   zone         = var.zone
#   tags         = ["http-server", "ssh-server"]

#   allow_stopping_for_update = true

#   boot_disk {
#     initialize_params {
#       # Updated from debian-12 to rhel-9
#       image = "rhel-cloud/rhel-9"
#       type  = "hyperdisk-balanced"
#     }
#   }

#   network_interface {
#     network    = "my-test-vpc"
#     subnetwork = "app-subnet"

#     access_config {
#       // Ephemeral IP
#     }
#   }

#   metadata = {
#     ssh-keys = "admin:${chomp(file("C:/Users/matta/.ssh/gcp_vm.pub"))}"
#   }

#   #   metadata_startup_script = file("nginx.sh")

#   depends_on = [google_compute_subnetwork.app-subnet]
# }

# # 2. Additional Storage Disk
# resource "google_compute_disk" "extra-storage" {
#   name = "extra-storage-disk"
#   type = "hyperdisk-balanced"
#   zone = var.zone
#   size = 20 # Size in GB
# }

# # 3. Attachment Block
# resource "google_compute_attached_disk" "default" {
#   device_name = "extra-disk"
#   disk        = google_compute_disk.extra-storage.id
#   instance    = google_compute_instance.rhel-vm-1.id
# }