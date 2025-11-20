output "vm_id" {
  description = "The ID of the virtual machine"
  value       = module.vm.vm_id
}

output "subnet_id" {
  description = "The ID of the subnet"
  value       = module.vnet.subnet_id
}

output "public_ip_address" {
  description = "Public IP of the virtual machine"
  value       = azurerm_public_ip.prod_public_ip.ip_address
}
