variable "name_prefix" {
  type = string
}

variable "zone" {
  type = string
}

resource "google_compute_instance" "vm" {
  name         = "${var.name_prefix}-vm-${terraform.workspace}"
  machine_type = "e2-micro"
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }
}

output "instance_name" {
  value = google_compute_instance.vm.name
}