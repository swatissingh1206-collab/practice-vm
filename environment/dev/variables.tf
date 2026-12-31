variable "subscription_id" {
  description = "Azure Subscription ID. Leave null if using the ARM_SUBSCRIPTION_ID environment variable."
  type        = string
  default     = null
}

variable "environment" {
  description = "Environment name applied to common tags (e.g., dev, stage, prod)."
  type        = string
  default     = "dev"
}

variable "common_tags" {
  description = "Baseline tags applied to all taggable resources."
  type        = map(string)
  default     = {}
}

variable "resource_groups" {
  description = "Map of Resource Groups to create."
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}

variable "virtual_networks" {
  description = "Map of Virtual Networks to create. rg_key references a key in resource_groups."
  type = map(object({
    name          = string
    rg_key        = string
    address_space = list(string)
    tags          = optional(map(string), {})
  }))
}

variable "subnets" {
  description = "Map of Subnets to create. rg_key references resource_groups; vnet_key references virtual_networks."
  type = map(object({
    name             = string
    rg_key           = string
    vnet_key         = string
    address_prefixes = list(string)
  }))
}

variable "virtual_machines" {
  description = "Map of Linux Virtual Machines to create. rg_key references resource_groups; subnet_key references subnets."
  type = map(object({
    name             = string
    rg_key           = string
    subnet_key       = string
    vm_size          = optional(string, "Standard_B2ats_v2")
    admin_username   = string
    os_disk_type     = optional(string, "StandardSSD_LRS")
    create_public_ip = optional(bool, false)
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
}

variable "admin_passwords" {
  description = "Map of admin passwords keyed by VM map key. Pass via a gitignored *.secret.tfvars file or TF_VAR_admin_passwords."
  type        = map(string)
  sensitive   = true
}
