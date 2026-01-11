resource "azurerm_virtual_network" "vnet" {
  name = var.vnet
  location = var.azurerm_resource_group_location
  resource_group_name = azurerm_resource_group.test.name
  address_space = ["20.0.0.0/16"]
  
}

resource "azurerm_subnet" "snet" {
  name = var.snet
  resource_group_name = azurerm_resource_group.test.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes = ["20.0.0.0/24"]
  
}

resource "azurerm_subnet" "snet1" {
  name = var.snet1
  resource_group_name = azurerm_resource_group.test.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes = ["20.1.0.0/24"]
  
}

resource "azurerm_network_interface" "nic" {
  name = var.nic
  location = var.azurerm_resource_group_location
  resource_group_name = azurerm_resource_group.test.name
  ip_configuration {
    name = var.ipc
    private_ip_address_allocation = "Dynamic"
    subnet_id = azurerm_subnet.snet.id
     
  }
  
}

resource "azurerm_storage_account" "sa" {
  name = var.sa
  location = var.azurerm_resource_group_location
  resource_group_name = azurerm_resource_group.test.name
  account_replication_type = "LRS"
  account_tier = "Standard"
  
}

resource "azurerm_windows_virtual_machine" "vm" {
  name = var.vm
  location = var.azurerm_resource_group_location
  admin_username = var.admin_username
  admin_password = var.admin_password
  resource_group_name = "azurerm_resource_group.test.name"
  network_interface_ids = [azurerm_network_interface.nic.id]
  size = "Standard_D2s_v3"
  os_disk {
    name = "vmdisk"
    caching = "ReadWrite"
    storage_account_type = "Premium_LRS"
  }
  source_image_reference {
    publisher = "microsoftwindowsserver"
    offer = "windowsServer"
    sku = "2022-datacenter-azure-edition"
    version = "latest"

  }
  boot_diagnostics {
    storage_account_uri = "azurerm_storage_account_sa.primary_blob_endpoint"


  }
}