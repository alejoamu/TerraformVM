output "vnet_id" {
  description = "ID de la vnet"
  value       = azurerm_virtual_network.this.id
}

output "subnet_id" {
  description = "ID de la subred"
  value       = azurerm_subnet.this.id
}

output "nsg_id" {
  description = "ID del NSG"
  value       = azurerm_network_security_group.this.id
}


