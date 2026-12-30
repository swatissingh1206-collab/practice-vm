output "virtual_machines" {
  description = "Map of created Linux Virtual Machines keyed by input map key."
  value = {
    for k, vm in azurerm_linux_virtual_machine.vm : k => {
      id                   = vm.id
      name                 = vm.name
      network_interface_id = azurerm_network_interface.nic[k].id
      private_ip_address   = azurerm_network_interface.nic[k].private_ip_address
      public_ip_address    = contains(keys(azurerm_public_ip.pip), k) ? azurerm_public_ip.pip[k].ip_address : null
    }
  }
}
