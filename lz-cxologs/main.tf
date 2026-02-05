provider "azurerm" {
  alias = "sub_dns" # Alias
  features {}
  subscription_id = "bd82f78c-d648-47ad-9520-2f155e701e71"
}

resource "azurerm_network_security_group" "nsg_main" {
  name                = "nsg-${var.project_name}-main-${var.default_location}"
  location            = var.default_location
  resource_group_name = data.azurerm_virtual_network.vnet.resource_group_name
}


module "vm-subnet-main" {
  source                              = "git::https://scm.clubmed.com/clubmed/cloudcommons/azure/platform-es/pf-terraform-module-subnet.git"
  subnet_name                         = "main"
  subnet_prefix                       = var.address_space_subnet_main
  project_name                        = var.project_name
  default_location                    = var.default_location
  network_security_group_id           = azurerm_network_security_group.nsg_main.id
  virtual_network_resource_group_name = data.azurerm_virtual_network.vnet.resource_group_name
  virtual_network_name                = data.azurerm_virtual_network.vnet.name
  delegations                         = []
}
