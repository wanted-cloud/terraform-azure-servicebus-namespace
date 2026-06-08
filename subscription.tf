resource "azurerm_servicebus_subscription" "this" {
  for_each = { for s in var.subscriptions : s.name => s }

  name     = each.value.name
  topic_id = azurerm_servicebus_topic.this[each.value.topic_name].id

  max_delivery_count                        = each.value.max_delivery_count
  lock_duration                             = each.value.lock_duration
  default_message_ttl                       = each.value.default_message_ttl
  auto_delete_on_idle                       = each.value.auto_delete_on_idle
  dead_lettering_on_message_expiration      = each.value.dead_lettering_on_message_expiration
  dead_lettering_on_filter_evaluation_error = each.value.dead_lettering_on_filter_evaluation_error
  batched_operations_enabled                = each.value.batched_operations_enabled
  requires_session                          = each.value.requires_session
  forward_to                                = each.value.forward_to
  forward_dead_lettered_messages_to         = each.value.forward_dead_lettered_messages_to
  status                                    = each.value.status

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_servicebus_subscription"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_servicebus_subscription"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_servicebus_subscription"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_servicebus_subscription"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
