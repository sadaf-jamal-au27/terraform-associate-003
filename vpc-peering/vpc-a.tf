resource "google_compute_network" "vpc_network_a" {
  name                    = "vpc-a"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet_a" {
  name          = "subnet-a"
  region       = var.region
  network      = google_compute_network.vpc_network_a.id
  ip_cidr_range = "10.10.0.0/24"
}