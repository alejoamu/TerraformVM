variable "resource_group_name" {
  description = "Nombre del grupo de recursos"
  type        = string
}

variable "location" {
  description = "Ubicación de Azure"
  type        = string
}

variable "vnet_name" {
  description = "Nombre de la red virtual"
  type        = string
}

variable "vnet_address_space" {
  description = "Rango de direcciones de la VNet"
  type        = list(string)
}

variable "subnet_name" {
  description = "Nombre de la subred"
  type        = string
}

variable "subnet_cidr" {
  description = "CIDR de la subred"
  type        = string
}

variable "nsg_name" {
  description = "Nombre del Network Security Group"
  type        = string
}

variable "allowed_source_cidr" {
  description = "CIDR permitido para acceder (SSH)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "tags" {
  description = "Mapa de etiquetas"
  type        = map(string)
  default     = {}
}