variable "azurerm_resource_group_name" {
  default = "test-demo"
  
}
variable "azurerm_resource_group_location" {
  default = "uk south"
}

variable "vnet" {
  default = "test-vnet"

}

variable "snet" {
  default = "tets-snet"
 
}

variable "snet1" {
  default = "tets-snet1"
  
}

variable "nic" {
  default = "test-nic"
  
}

variable "ipc" {
  default = "nic-ipc"
}

variable "sa" {
    default = "testsadevops"
  
}

variable "vm" {
    default = "test-vm"

  
}
variable "admin_username" {
    default = "azureuser"
  
}
variable "admin_password" {
    default = "azureuser@123"
  
}
