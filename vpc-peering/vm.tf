resource "google_compute_instance" "vm_a" {
    name = "vm-a"
    machine_type = "e2-micro"
    zone = "asia-southeast1-a"

    boot_disk {
        initialize_params {
            image = "debian-cloud/debian-12"
        }
    }
    network_interface {
        network = google_compute_network.vpc_network_a.name
        subnetwork = google_compute_subnetwork.subnet_a.name
        access_config {
            // Ephemeral IP
        }
    }
}


resource "google_compute_instance" "vm_b" {
    name = "vm-b"
    provider = google.project_b
    machine_type = "e2-micro"
    zone = "asia-southeast1-b"
    boot_disk {
        initialize_params {
            image = "debian-cloud/debian-12"
        }
    }
    network_interface {
        network = google_compute_network.vpc_network_b.self_link
        subnetwork = google_compute_subnetwork.subnet_b.self_link
        access_config {
            // Ephemeral IP
        }
    }
}