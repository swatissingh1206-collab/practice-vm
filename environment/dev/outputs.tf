output "resource_groups" {
  description = "Created Resource Group details keyed by map key."
  value       = module.rg.resource_groups
}

output "virtual_networks" {
  description = "Created Virtual Network details keyed by map key."
  value       = module.vnet.virtual_networks
}

output "subnets" {
  description = "Created Subnet details keyed by map key."
  value       = module.snet.subnets
}

output "virtual_machines" {
  description = "Created Linux VM details keyed by map key."
  value       = module.vm.virtual_machines
}

output "app_service_name" {
  description = "Name of the Azure Linux Web App."
  value       = azurerm_linux_web_app.app.name
}

output "app_service_url" {
  description = "Default HTTPS URL of the Azure Linux Web App."
  value       = "https://${azurerm_linux_web_app.app.default_hostname}"
}

output "postgres_fqdn" {
  description = "FQDN of the Azure PostgreSQL Flexible Server."
  value       = azurerm_postgresql_flexible_server.db.fqdn
}
