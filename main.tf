resource "azurerm_resource_group" "prod" {
  name     = var.resource_group_name
  location = var.location
}

module "vnet" {
  source              = "./modules/vnet"
  vnet_name           = "prod-vnet"
  address_space       = ["10.10.0.0/16"]
  location            = azurerm_resource_group.prod.location
  resource_group_name = azurerm_resource_group.prod.name
  subnet_name         = "prod-subnet"
  subnet_prefixes     = ["10.10.1.0/24"]
}

module "nsg" {
  source              = "./modules/nsg"
  nsg_name            = "prod-nsg"
  location            = azurerm_resource_group.prod.location
  resource_group_name = azurerm_resource_group.prod.name
}

resource "azurerm_subnet_network_security_group_association" "prod_subnet_nsg_assoc" {
  subnet_id                 = module.vnet.subnet_id
  network_security_group_id = module.nsg.nsg_id
}

resource "azurerm_public_ip" "prod_public_ip" {
  name                = "prod-public-ip"
  location            = azurerm_resource_group.prod.location
  resource_group_name = azurerm_resource_group.prod.name
  allocation_method   = "Static"
  sku                 = "Standard"
}

module "vm" {
  source              = "./modules/vm"
  nic_name            = "prod-nic"
  location            = azurerm_resource_group.prod.location
  resource_group_name = azurerm_resource_group.prod.name
  subnet_id           = module.vnet.subnet_id
  public_ip_id        = azurerm_public_ip.prod_public_ip.id
  vm_name             = "prod-linux-vm"
  vm_size             = "Standard_D2s_v3"
  admin_username      = var.admin_username
  ssh_public_key      = file("~/.ssh/id_rsa.pub")
}
