/*
 * # wanted-cloud/terraform-azure-servicebus-namespace
 *
 * Azure Service Bus namespace Terraform building block module with bundled queues, topics, and subscriptions.
 */

resource "azurerm_servicebus_namespace" "this" {
  name                = var.name
  location            = var.location != "" ? var.location : data.azurerm_resource_group.this.location
  resource_group_name = data.azurerm_resource_group.this.name

  sku                           = var.sku
  capacity                      = var.capacity
  premium_messaging_partitions  = var.premium_messaging_partitions
  local_auth_enabled            = var.local_auth_enabled
  public_network_access_enabled = var.public_network_access_enabled
  minimum_tls_version           = var.minimum_tls_version

  dynamic "identity" {
    for_each = var.identity != null ? [1] : []
    content {
      type         = var.identity.type
      identity_ids = var.identity.identity_ids
    }
  }

  dynamic "customer_managed_key" {
    for_each = var.customer_managed_key != null ? [1] : []
    content {
      key_vault_key_id                  = var.customer_managed_key.key_vault_key_id
      identity_id                       = var.customer_managed_key.identity_id
      infrastructure_encryption_enabled = var.customer_managed_key.infrastructure_encryption_enabled
    }
  }

  dynamic "network_rule_set" {
    for_each = var.network_rule_set != null ? [1] : []
    content {
      default_action                = var.network_rule_set.default_action
      public_network_access_enabled = var.network_rule_set.public_network_access_enabled
      trusted_services_allowed      = var.network_rule_set.trusted_services_allowed
      ip_rules                      = var.network_rule_set.ip_rules

      dynamic "network_rules" {
        for_each = var.network_rule_set.network_rules != null ? var.network_rule_set.network_rules : []
        content {
          subnet_id                            = network_rules.value.subnet_id
          ignore_missing_vnet_service_endpoint = network_rules.value.ignore_missing_vnet_service_endpoint
        }
      }
    }
  }

  tags = merge(local.metadata.tags, var.tags)

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_servicebus_namespace"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_servicebus_namespace"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_servicebus_namespace"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_servicebus_namespace"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
