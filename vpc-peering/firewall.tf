resource "google_compute_firewall" "allow_a_from_b" {
    name = "allow-vpc-a"
    network = google_compute_network.vpc_network_a.name

    source_ranges = ["10.20.0.0/24"]
    allow {
        protocol = "icmp"
    }
    allow {
        protocol = "tcp"
        ports    = ["22"]
    }
}

resource "google_compute_firewall" "allow_b_from_a" {
    name = "allow-vpc-b"
    provider = google.project_b
    network = google_compute_network.vpc_network_b.name

    source_ranges = ["10.10.0.0/24"]
    allow {
        protocol = "icmp"
    }
    allow {
        protocol = "tcp"
        ports    = ["22"]
    }
}