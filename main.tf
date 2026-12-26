# Personal learning project - Azure storage with Terraform
terraform { required_providers { azurerm = { source = "hashicorp/azurerm" } } }
provider "azurerm" { features {} }
resource "azurerm_resource_group" "rg" { name = "rg-storage-lab" location = "centralindia" }
resource "azurerm_storage_account" "sa" {
  name = "farheenstoragelab01"
  resource_group_name = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  account_tier = "Standard"
  account_replication_type = "LRS"
}
