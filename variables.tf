variable "resource_group_name" {
  description = "Nombre del grupo de recursos"
  default     = "example-resources"
}

variable "location" {
  description = "Ubicación de Azure"
  default     = "West Europe"
}

variable "admin_username" {
  description = "Nombre de usuario administrador"
  type        = string
}

variable "admin_password" {
  description = "Contraseña del administrador (debe cumplir con los requisitos de Azure: mínimo 8 caracteres, incluir mayúsculas, minúsculas, números y símbolos)"
  type        = string
  sensitive   = true
}

variable "allowed_source_cidr" {
  description = "CIDR autorizado para acceder a SSH"
  type        = string
  default     = "0.0.0.0/0"
}