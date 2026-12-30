locals {
  base_tags = merge(
    {
      Environment = var.environment
      ManagedBy   = "Terraform"
    },
    var.common_tags
  )
}

module "rg" {
  source = "../../modules/azurerm_rg"

  resource_groups = {
    for k, v in var.resource_groups : k => {
      name     = v.name
      location = v.location
      tags     = merge(local.base_tags, v.tags)
    }
  }
}

module "vnet" {
  source = "../../modules/azurerm_vnet"

  virtual_networks = {
    for k, v in var.virtual_networks : k => {
      name                = v.name
      location            = module.rg.resource_groups[v.rg_key].location
      resource_group_name = module.rg.resource_groups[v.rg_key].name
      address_space       = v.address_space
      tags                = merge(local.base_tags, v.tags)
    }
  }
}

module "snet" {
  source = "../../modules/azurerm_snet"

  subnets = {
    for k, v in var.subnets : k => {
      name                 = v.name
      resource_group_name  = module.rg.resource_groups[v.rg_key].name
      virtual_network_name = module.vnet.virtual_networks[v.vnet_key].name
      address_prefixes     = v.address_prefixes
    }
  }
}

module "vm" {
  source = "../../modules/azurerm_vm"

  virtual_machines = {
    for k, v in var.virtual_machines : k => {
      name                   = v.name
      resource_group_name    = module.rg.resource_groups[v.rg_key].name
      location               = module.rg.resource_groups[v.rg_key].location
      subnet_id              = module.snet.subnets[v.subnet_key].id
      vm_size                = v.vm_size
      admin_username         = v.admin_username
      os_disk_type           = v.os_disk_type
      create_public_ip       = v.create_public_ip
      source_image_reference = v.source_image_reference
      tags                   = merge(local.base_tags, v.tags)
    }
  }

  admin_passwords = var.admin_passwords
}
