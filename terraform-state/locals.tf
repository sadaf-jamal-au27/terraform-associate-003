locals {
    env = terraform.workspace
    is_prod = local.env == "prod"
    prefix = "${local.env}-platform"

    vm_count = {
        dev = 1
        staging = 2
        prod = 3
    }
    vm_size = {
        dev = "e2-small"
        staging = "e2-medium"
        prod = "e2-standard-4"
    }

}