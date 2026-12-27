terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "sttfstateazurerm2026"
    container_name       = "tfstate"
    key                  = "azurerm-resource-group.tfstate"

    use_azuread_auth = true
    use_oidc         = true
  }
}
