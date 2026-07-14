module "resource_group" {
  source   = "./modules/resource-group"

  rg_name  = "employee-devops-rg"
  location = "Central India"
}