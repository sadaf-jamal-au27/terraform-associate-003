output "instance_name" {
  value = google_compute_instance.vm.name
}

output "workspace" {
  value = terraform.workspace
}