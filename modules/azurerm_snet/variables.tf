variable "subnets" {
  description = "Map of Subnets to create."
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))

  validation {
    condition     = alltrue([for v in values(var.subnets) : length(v.address_prefixes) > 0])
    error_message = "Every subnet must have at least one CIDR prefix in address_prefixes."
  }
}
