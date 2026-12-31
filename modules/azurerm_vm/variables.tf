variable "virtual_machines" {
  description = "Map of Linux Virtual Machines to create."
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    subnet_id           = string
    vm_size             = optional(string, "Standard_B2ats_v2")
    admin_username      = string
    os_disk_type        = optional(string, "StandardSSD_LRS")
    create_public_ip    = optional(bool, false)
    source_image_reference = optional(object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
      }), {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts-gen2"
      version   = "latest"
    })
    tags = optional(map(string), {})
  }))

  validation {
    condition = alltrue([
      for v in values(var.virtual_machines) :
      contains(["Standard_LRS", "StandardSSD_LRS", "Premium_LRS"], v.os_disk_type)
    ])
    error_message = "Every VM os_disk_type must be one of: Standard_LRS, StandardSSD_LRS, Premium_LRS."
  }
}

variable "admin_passwords" {
  description = "Map of admin passwords keyed by VM map key. Kept separate from virtual_machines so it can be marked sensitive without breaking for_each."
  type        = map(string)
  sensitive   = true
}
