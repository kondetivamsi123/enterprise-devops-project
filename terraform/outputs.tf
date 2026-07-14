output "resource_group_name" {
  value = module.resource_group.resource_group_name
}

output "resource_group_location" {
  value = azurerm_resource_group.employee_rg.location
}


output "vnet_name" {

  value = azurerm_virtual_network.vnet.name

}

output "subnet_name" {

  value = azurerm_subnet.subnet.name

}

output "subscription_id" {
  value = data.azurerm_client_config.current.subscription_id
}

output "tenant_id" {
  value = data.azurerm_client_config.current.tenant_id
}

module "resource_group" {

 source="./modules/resource-group"

 rg_name="employee-rg"

 location="Central India"

}

module "storage" {
  source = "./modules/storage"

  storage_account_name = "vamsitfstate12345"
  resource_group_name  = "employee-devops-rg"
  location             = "Central India"
}
