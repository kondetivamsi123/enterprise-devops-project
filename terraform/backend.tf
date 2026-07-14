

terraform {

  backend "azurerm" {
    resource_group_name  = "employee-devops-rg"

    storage_account_name = "vamsitfstate12345"

    container_name       = "tfstate"

    key                  = "terraform.tfstate"

  }

}