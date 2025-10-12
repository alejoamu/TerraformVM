variable "resource_group_name" {
  description = "Nombre del grupo de recursos"
  type        = string
}

variable "location" {
  description = "Ubicación de Azure"
  type        = string
}

variable "subnet_id" {
  description = "ID de la subred"
  type        = string
}

variable "public_ip_name" {
  description = "Nombre de la IP pública"
  type        = string
}

variable "nic_name" {
  description = "Nombre de la NIC"
  type        = string
}

variable "vm_name" {
  description = "Nombre de la máquina virtual"
  type        = string
}

variable "vm_size" {
  description = "Tamaño de la máquina virtual"
  type        = string
}

variable "admin_username" {
  description = "Usuario administrador"
  type        = string
}

variable "admin_password" {
  description = "Contraseña del administrador"
  type        = string
  sensitive   = true
  default     = null
}

variable "disable_password_authentication" {
  description = "Si true, solo SSH keys"
  type        = bool
  default     = true
}

variable "os_disk_storage_account_type" {
  description = "Tipo de almacenamiento del disco del SO"
  type        = string
  default     = "Standard_LRS"
}

variable "tags" {
  description = "Etiquetas comunes"
  type        = map(string)
  default     = {}
}


