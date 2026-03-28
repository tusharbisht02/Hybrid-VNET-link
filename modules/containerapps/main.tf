# Optional Container Apps environment with VNet integration
resource "azurerm_container_app_environment" "this" {
  name                = "${var.prefix}-${var.environment}-ca-env"
  location            = var.location
  resource_group_name = var.resource_group_name

  app_logs {
    destination = "log-analytics"
    log_analytics_configuration {
      customer_id = ""
      shared_key  = ""
    }
  }

  dapr_instrumentation_key = ""
  tags = merge(var.tags, {
    component   = "containerapps-env"
    environment = var.environment
    prefix      = var.prefix
  })
}

resource "azurerm_container_app_custom_domain" "example" {
  count = 0
  # This is left intentionally optional and can be configured by customer
  name                = "example-domain"
  resource_group_name = var.resource_group_name
  environment_id      = azurerm_container_app_environment.this.id
  domain_name         = "example.${var.environment}.local"
  thumbprint          = ""
}

output "containerapps_environment_id" {
  value = azurerm_container_app_environment.this.id
}
