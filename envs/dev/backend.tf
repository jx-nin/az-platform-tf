terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-prod-ceu"
    storage_account_name = "sttfstate830ec5f6"
    container_name       = "tfstate"
    key                  = "dev/platform.tfstate"
    use_azuread_auth     = true
  }
}
