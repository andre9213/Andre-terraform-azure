variable "resource_group_name" {
  type        = string
  description = "El nombre del Resource Group donde se creará la VNet."
}

variable "location" {
  type        = string
  description = "La región de Azure (ej. eastus, westeurope)."
}

variable "vnet_name" {
  type        = string
  description = "El nombre que tendrá la Virtual Network."
}

variable "vnet_address_space" {
  type        = list(string)
  description = "El bloque CIDR principal de la VNet. Ejemplo: ['10.0.0.0/16']"
}

variable "subnets" {
  type = map(object({
    address_prefixes = list(string)
  }))
  description = "Un mapa con los nombres de las subnets y sus respectivos rangos CIDR."
}