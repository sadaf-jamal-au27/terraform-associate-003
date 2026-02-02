resource "google_compute_network" "vpc_network_b" {
  provider                = google.project_b
  name                    = "vpc-b"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet_b" {
  provider      = google.project_b
  name          = "subnet-b"
  region       = var.region
  network      = google_compute_network.vpc_network_b.id
  ip_cidr_range = "10.20.0.0/24"
}