output "servicebus_namespace" {
  description = "The Service Bus namespace resource."
  value       = azurerm_servicebus_namespace.this
}

output "queues" {
  description = "Map of Service Bus queue resources, keyed by queue name."
  value       = azurerm_servicebus_queue.this
}

output "topics" {
  description = "Map of Service Bus topic resources, keyed by topic name."
  value       = azurerm_servicebus_topic.this
}

output "subscriptions" {
  description = "Map of Service Bus subscription resources, keyed by subscription name."
  value       = azurerm_servicebus_subscription.this
}
