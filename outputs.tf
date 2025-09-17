output "resource_group_name" {
  description = "Nombre del grupo de recursos"
  value       = azurerm_resource_group.example.name
}

output "public_ip_address" {
  description = "Dirección IP pública de la VM"
  value       = azurerm_public_ip.example.ip_address
}

output "admin_username" {
  description = "Nombre de usuario administrador"
  value       = var.admin_username
}

output "ssh_connection_command" {
  description = "Comando para conectarse via SSH"
  value       = "ssh ${var.admin_username}@${azurerm_public_ip.example.ip_address}"
}