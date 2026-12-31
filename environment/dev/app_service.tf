resource "azurerm_service_plan" "app" {
  name                = var.app_service_plan_name
  resource_group_name = module.rg.resource_groups["dev_rg"].name
  location            = module.rg.resource_groups["dev_rg"].location
  os_type             = "Linux"
  sku_name            = "B1"

  tags = local.base_tags
}

resource "azurerm_linux_web_app" "app" {
  name                = var.web_app_name
  resource_group_name = module.rg.resource_groups["dev_rg"].name
  location            = module.rg.resource_groups["dev_rg"].location
  service_plan_id     = azurerm_service_plan.app.id

  site_config {
    always_on = false

    application_stack {
      node_version = "20-lts"
    }
  }

  app_settings = {
    "PORT"                           = "8080"
    "WEBSITE_NODE_DEFAULT_VERSION"   = "~20"
    "SCM_DO_BUILD_DURING_DEPLOYMENT" = "true"
    "PGHOST"                         = azurerm_postgresql_flexible_server.db.fqdn
    "PGDATABASE"                     = azurerm_postgresql_flexible_server_database.db.name
    "PGUSER"                         = var.db_admin_username
    "PGPASSWORD"                     = var.db_admin_password
    "PGPORT"                         = "5432"
    "PGSSLMODE"                      = "require"
    "DATABASE_URL"                   = "postgresql://${var.db_admin_username}:${var.db_admin_password}@${azurerm_postgresql_flexible_server.db.fqdn}:5432/${azurerm_postgresql_flexible_server_database.db.name}?sslmode=require"
  }

  tags = local.base_tags
}
