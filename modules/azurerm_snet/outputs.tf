output "subnets" {
  description = "Map of created Subnets keyed by input map key."
  value = {
    for k, snet in azurerm_subnet.snet : k => {
      id   = snet.id
      name = snet.name
    }
  }
}
