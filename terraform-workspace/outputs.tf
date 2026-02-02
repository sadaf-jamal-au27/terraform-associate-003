output "workspace_name" {
    value = terraform.workspace
}

output "vpc_name" {
    value = google_compute_network.vpc.name
}