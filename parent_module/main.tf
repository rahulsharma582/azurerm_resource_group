module "azurerm_resource_group" {
  source = "../child_module/azurerm_resource_group"
  rg     = var.rg
}