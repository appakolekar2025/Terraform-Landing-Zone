
module "rg" {
    source = "../module/azurerm_resource_group"
  rgs = var.resource_group
}

module "vnet" {
  depends_on = [ var.resource_group ]
  source = "../module/azurerm_virtual_network"
  vnet = var.virtual_network
  
}

module "snets" {
  depends_on = [ var.virtual_network ]
  source = "../module/azurerm_subnet"
snets=var.subnet
  
}