data "azurerm_virtual_network" "vnet" {
  name                = "vnet-${var.project_name}-${var.default_location}"
  resource_group_name = "rg-${var.project_name}-${var.default_location}-network"
}

data "azurerm_client_config" "current" {
}

# data "azurerm_resource_group" "rg_dns" {
#   provider = azurerm.sub_dns
#   name     = "mg-Clubmed-es-dns"
# }

# data "azurerm_dns_zone" "zone" {
#   provider            = azurerm.sub_dns
#   name                = var.suffix_custom_domain_fd
#   resource_group_name = data.azurerm_resource_group.rg_dns.name
# }