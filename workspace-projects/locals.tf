locals {
  prefix      = terraform.workspace
  protect_prod = terraform.workspace == "prod" ? true : false
}