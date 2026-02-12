# resource "google_storage_bucket" "my_bucket" {
#   name          = "my-workload-bucket-12345"
#   location      = "US"
#   force_destroy = true

#   lifecycle_rule {
#     action {
#       type = "Delete"
#     }
#     condition {
#       age = 365 # Delete objects older than 365 days
#     }
#   }
# }