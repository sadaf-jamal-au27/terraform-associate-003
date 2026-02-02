resource "google_compute_instance" "vm" {
    count = var.vm_count
    name = "${var.prefix}-vm-${count.index}"
    machine_type = var.machine_type
    zone = "us-central1-a"
    allow_stopping_for_update = true

    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }

    network_interface {
        network    = var.vpc_id
        subnetwork = var.subnet_id
        access_config {}
    }
}