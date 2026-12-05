resource "google_compute_network" "practice_vpc" {
  name                    = "practice-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "practice_subnet" {
  name          = "practice-subnet"
  region        = var.region
  ip_cidr_range = "10.10.1.0/24"
  network       = google_compute_network.practice_vpc.id
}