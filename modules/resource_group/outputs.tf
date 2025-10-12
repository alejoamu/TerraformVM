output "name" {
  description = "Nombre del grupo de recursos"
  value       = azurerm_resource_group.this.name
}

output "location" {
  description = "Ubicación del grupo de recursos"
  value       = azurerm_resource_group.this.location
}

output "id" {
  description = "ID del grupo de recursos"
  value       = azurerm_resource_group.this.id
}


