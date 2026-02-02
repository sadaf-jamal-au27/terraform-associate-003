output "environment" {
    value = terraform.workspace
}

output "state_prefix" {
    value = local.prefix
}