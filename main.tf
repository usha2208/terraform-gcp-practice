
resource "google_storage_bucket" "my_bucket" {
  name                        = "bucket-usha"
  location                    = "US"
  storage_class               = "STANDARD"
  uniform_bucket_level_access = true
  force_destroy               = false

  versioning {
    enabled = true
  }
}
