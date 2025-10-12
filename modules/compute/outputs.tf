output "public_ip_address" {
  description = "Dirección IP pública"
  value       = azurerm_public_ip.this.ip_address
}

output "nic_id" {
  description = "ID de la NIC"
  value       = azurerm_network_interface.this.id
}

output "vm_id" {
  description = "ID de la VM"
  value       = azurerm_linux_virtual_machine.this.id
}


