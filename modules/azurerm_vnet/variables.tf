variable "virtual_networks" {
  description = "Map of Virtual Networks to create."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    tags                = optional(map(string), {})
  }))

  validation {
    condition     = alltrue([for v in values(var.virtual_networks) : length(v.address_space) > 0])
    error_message = "Every virtual network must have at least one CIDR block in address_space."
  }
}
