variable "name" {
  description = "Name of the Service Bus namespace."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group in which the Service Bus namespace will be created."
  type        = string
}

variable "location" {
  description = "Location of the resource group in which the Service Bus namespace will be created, if not set it will be the same as the resource group."
  type        = string
  default     = ""
}

variable "sku" {
  description = "Defines the SKU of the Service Bus namespace. Possible values are Basic, Standard, and Premium."
  type        = string
  default     = "Standard"

  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.sku)
    error_message = "Invalid sku. Allowed values: Basic, Standard, Premium."
  }
}

variable "capacity" {
  description = "Specifies the capacity. Only valid for Premium SKU. Possible values are 0, 1, 2, 4, 8 and 16."
  type        = number
  default     = 0

  validation {
    condition     = contains([0, 1, 2, 4, 8, 16], var.capacity)
    error_message = "Invalid capacity. Allowed values: 0, 1, 2, 4, 8, 16."
  }
}

variable "premium_messaging_partitions" {
  description = "Specifies the number of messaging partitions. Only valid for Premium SKU."
  type        = number
  default     = 1
}

variable "local_auth_enabled" {
  description = "Whether local authentication (SAS) is enabled for the Service Bus namespace."
  type        = bool
  default     = true
}

variable "public_network_access_enabled" {
  description = "Whether public network access is enabled for the Service Bus namespace."
  type        = bool
  default     = true
}

variable "minimum_tls_version" {
  description = "The minimum supported TLS version for this Service Bus namespace. Possible values are 1.0, 1.1, and 1.2."
  type        = string
  default     = "1.2"

  validation {
    condition     = contains(["1.0", "1.1", "1.2"], var.minimum_tls_version)
    error_message = "Invalid minimum_tls_version. Allowed values: 1.0, 1.1, 1.2."
  }
}

variable "identity" {
  description = "Managed identity configuration for the Service Bus namespace."
  type = object({
    type         = string
    identity_ids = optional(list(string))
  })
  default = null
}

variable "customer_managed_key" {
  description = "Customer managed key configuration for encryption. Only valid for Premium SKU."
  type = object({
    key_vault_key_id                  = string
    identity_id                       = string
    infrastructure_encryption_enabled = optional(bool, false)
  })
  default = null
}

variable "network_rule_set" {
  description = "Network rule set configuration for the Service Bus namespace."
  type = object({
    default_action                = optional(string, "Allow")
    public_network_access_enabled = optional(bool, true)
    trusted_services_allowed      = optional(bool, false)
    ip_rules                      = optional(list(string), [])
    network_rules = optional(list(object({
      subnet_id                            = string
      ignore_missing_vnet_service_endpoint = optional(bool, false)
    })), [])
  })
  default = null
}

variable "tags" {
  description = "A map of tags to assign to the Service Bus namespace."
  type        = map(string)
  default     = {}
}

variable "queues" {
  description = "List of Service Bus queues to create in the namespace."
  type = list(object({
    name                                    = string
    max_size_in_megabytes                   = optional(number, 1024)
    default_message_ttl                     = optional(string)
    lock_duration                           = optional(string, "PT1M")
    dead_lettering_on_message_expiration    = optional(bool, false)
    duplicate_detection_history_time_window = optional(string)
    requires_duplicate_detection            = optional(bool, false)
    requires_session                        = optional(bool, false)
    partitioning_enabled                    = optional(bool, false)
    batched_operations_enabled              = optional(bool, true)
    express_enabled                         = optional(bool, false)
    max_delivery_count                      = optional(number, 10)
    forward_to                              = optional(string)
    forward_dead_lettered_messages_to       = optional(string)
    status                                  = optional(string, "Active")
  }))
  default = []
}

variable "topics" {
  description = "List of Service Bus topics to create in the namespace."
  type = list(object({
    name                                    = string
    max_size_in_megabytes                   = optional(number, 1024)
    default_message_ttl                     = optional(string)
    duplicate_detection_history_time_window = optional(string)
    requires_duplicate_detection            = optional(bool, false)
    support_ordering                        = optional(bool, false)
    partitioning_enabled                    = optional(bool, false)
    batched_operations_enabled              = optional(bool, true)
    express_enabled                         = optional(bool, false)
    status                                  = optional(string, "Active")
  }))
  default = []
}

variable "subscriptions" {
  description = "List of Service Bus subscriptions to create. Each subscription references its parent topic by name from var.topics."
  type = list(object({
    name                                      = string
    topic_name                                = string
    max_delivery_count                        = number
    lock_duration                             = optional(string, "PT1M")
    default_message_ttl                       = optional(string)
    auto_delete_on_idle                       = optional(string)
    dead_lettering_on_message_expiration      = optional(bool, false)
    dead_lettering_on_filter_evaluation_error = optional(bool, true)
    batched_operations_enabled                = optional(bool, true)
    requires_session                          = optional(bool, false)
    forward_to                                = optional(string)
    forward_dead_lettered_messages_to         = optional(string)
    status                                    = optional(string, "Active")
  }))
  default = []
}
