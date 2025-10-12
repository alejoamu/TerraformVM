output "resource_group_name" {
  description = "Nombre del grupo de recursos"
  value       = module.resource_group.name
}

output "public_ip_address" {
  description = "Dirección IP pública de la VM"
  value       = module.compute.public_ip_address
}

output "admin_username" {
  description = "Nombre de usuario administrador"
  value       = var.admin_username
}

output "ssh_connection_command" {
  description = "Comando para conectarse via SSH"
  value       = "ssh ${var.admin_username}@${module.compute.public_ip_address}"
}