module "resource_group" {
  source = "./modules/resource-group"

  rg_name  = var.resource_group_name
  location = var.location
}
