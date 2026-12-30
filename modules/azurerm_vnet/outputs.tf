output "virtual_networks" {
  description = "Map of created Virtual Networks keyed by input map key."
  value = {
    for k, vnet in azurerm_virtual_network.vnet : k => {
      id   = vnet.id
      name = vnet.name
    }
  }
}
