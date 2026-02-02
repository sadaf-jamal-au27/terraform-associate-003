# we use terraform workspace for managing multiple environment with the same


resource "google_compute_network" "vpc" {
    name = "vpc-${terraform.workspace}"
    auto_create_subnetworks = false
    project = "sadaf-network-project"
}