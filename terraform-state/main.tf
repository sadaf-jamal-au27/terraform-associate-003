module "network" {
    source = "./modules/network"
    prefix = local.prefix
    is_prod = local.is_prod
}

module "compute" {
    source = "./modules/compute"
    prefix = local.prefix
    vm_count = local.vm_count[local.env]
    vpc_id = module.network.vpc_id
    subnet_id = module.network.subnet_id
    machine_type = local.vm_size[local.env]
}