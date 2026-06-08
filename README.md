<!-- BEGIN_TF_DOCS -->
# wanted-cloud/terraform-azure-servicebus-namespace

Azure Service Bus namespace Terraform building block module with bundled queues, topics, and subscriptions.

## Table of contents

- [Requirements](#requirements)
- [Providers](#providers)
- [Variables](#inputs)
- [Outputs](#outputs)
- [Resources](#resources)
- [Usage](#usage)
- [Contributing](#contributing)

## Requirements

The following requirements are needed by this module:

- <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) (>= 1.9)

- <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) (>=4.20.0)

## Providers

The following providers are used by this module:

- <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) (4.76.0)

## Required Inputs

The following input variables are required:

### <a name="input_name"></a> [name](#input\_name)

Description: Name of the Service Bus namespace.

Type: `string`

### <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name)

Description: Name of the resource group in which the Service Bus namespace will be created.

Type: `string`

## Optional Inputs

The following input variables are optional (have default values):

### <a name="input_capacity"></a> [capacity](#input\_capacity)

Description: Specifies the capacity. Only valid for Premium SKU. Possible values are 0, 1, 2, 4, 8 and 16.

Type: `number`

Default: `0`

### <a name="input_customer_managed_key"></a> [customer\_managed\_key](#input\_customer\_managed\_key)

Description: Customer managed key configuration for encryption. Only valid for Premium SKU.

Type:

```hcl
object({
    key_vault_key_id                  = string
    identity_id                       = string
    infrastructure_encryption_enabled = optional(bool, false)
  })
```

Default: `null`

### <a name="input_identity"></a> [identity](#input\_identity)

Description: Managed identity configuration for the Service Bus namespace.

Type:

```hcl
object({
    type         = string
    identity_ids = optional(list(string))
  })
```

Default: `null`

### <a name="input_local_auth_enabled"></a> [local\_auth\_enabled](#input\_local\_auth\_enabled)

Description: Whether local authentication (SAS) is enabled for the Service Bus namespace.

Type: `bool`

Default: `true`

### <a name="input_location"></a> [location](#input\_location)

Description: Location of the resource group in which the Service Bus namespace will be created, if not set it will be the same as the resource group.

Type: `string`

Default: `""`

### <a name="input_metadata"></a> [metadata](#input\_metadata)

Description: Metadata definitions for the module, this is optional construct allowing override of the module defaults defintions of validation expressions, error messages, resource timeouts and default tags.

Type:

```hcl
object({
    resource_timeouts = optional(
      map(
        object({
          create = optional(string, "30m")
          read   = optional(string, "5m")
          update = optional(string, "30m")
          delete = optional(string, "30m")
        })
      ), {}
    )
    tags                     = optional(map(string), {})
    validator_error_messages = optional(map(string), {})
    validator_expressions    = optional(map(string), {})
  })
```

Default: `{}`

### <a name="input_minimum_tls_version"></a> [minimum\_tls\_version](#input\_minimum\_tls\_version)

Description: The minimum supported TLS version for this Service Bus namespace. Possible values are 1.0, 1.1, and 1.2.

Type: `string`

Default: `"1.2"`

### <a name="input_network_rule_set"></a> [network\_rule\_set](#input\_network\_rule\_set)

Description: Network rule set configuration for the Service Bus namespace.

Type:

```hcl
object({
    default_action                = optional(string, "Allow")
    public_network_access_enabled = optional(bool, true)
    trusted_services_allowed      = optional(bool, false)
    ip_rules                      = optional(list(string), [])
    network_rules = optional(list(object({
      subnet_id                            = string
      ignore_missing_vnet_service_endpoint = optional(bool, false)
    })), [])
  })
```

Default: `null`

### <a name="input_premium_messaging_partitions"></a> [premium\_messaging\_partitions](#input\_premium\_messaging\_partitions)

Description: Specifies the number of messaging partitions. Only valid for Premium SKU.

Type: `number`

Default: `1`

### <a name="input_public_network_access_enabled"></a> [public\_network\_access\_enabled](#input\_public\_network\_access\_enabled)

Description: Whether public network access is enabled for the Service Bus namespace.

Type: `bool`

Default: `true`

### <a name="input_queues"></a> [queues](#input\_queues)

Description: List of Service Bus queues to create in the namespace.

Type:

```hcl
list(object({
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
```

Default: `[]`

### <a name="input_sku"></a> [sku](#input\_sku)

Description: Defines the SKU of the Service Bus namespace. Possible values are Basic, Standard, and Premium.

Type: `string`

Default: `"Standard"`

### <a name="input_subscriptions"></a> [subscriptions](#input\_subscriptions)

Description: List of Service Bus subscriptions to create. Each subscription references its parent topic by name from var.topics.

Type:

```hcl
list(object({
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
```

Default: `[]`

### <a name="input_tags"></a> [tags](#input\_tags)

Description: A map of tags to assign to the Service Bus namespace.

Type: `map(string)`

Default: `{}`

### <a name="input_topics"></a> [topics](#input\_topics)

Description: List of Service Bus topics to create in the namespace.

Type:

```hcl
list(object({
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
```

Default: `[]`

## Outputs

The following outputs are exported:

### <a name="output_queues"></a> [queues](#output\_queues)

Description: Map of Service Bus queue resources, keyed by queue name.

### <a name="output_servicebus_namespace"></a> [servicebus\_namespace](#output\_servicebus\_namespace)

Description: The Service Bus namespace resource.

### <a name="output_subscriptions"></a> [subscriptions](#output\_subscriptions)

Description: Map of Service Bus subscription resources, keyed by subscription name.

### <a name="output_topics"></a> [topics](#output\_topics)

Description: Map of Service Bus topic resources, keyed by topic name.

## Resources

The following resources are used by this module:

- [azurerm_servicebus_namespace.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/servicebus_namespace) (resource)
- [azurerm_servicebus_queue.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/servicebus_queue) (resource)
- [azurerm_servicebus_subscription.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/servicebus_subscription) (resource)
- [azurerm_servicebus_topic.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/servicebus_topic) (resource)
- [azurerm_resource_group.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/resource_group) (data source)

## Usage

> For more detailed examples navigate to `examples` folder of this repository.

Module was also published via Terraform Registry and can be used as a module from the registry.

```hcl
module "example" {
  source  = "wanted-cloud/..."
  version = "x.y.z"
}
```

### Basic usage example

The minimal usage for the module is as follows:

```hcl
module "example" {
  source = "../.."

  name                = "example-sb"
  resource_group_name = "example-rg"
}
```
## Contributing

_Contributions are welcomed and must follow [Code of Conduct](https://github.com/wanted-cloud/.github?tab=coc-ov-file) and common [Contributions guidelines](https://github.com/wanted-cloud/.github/blob/main/docs/CONTRIBUTING.md)._

> If you'd like to report security issue please follow [security guidelines](https://github.com/wanted-cloud/.github?tab=security-ov-file).
---
<sup><sub>_2025 &copy; All rights reserved - WANTED.solutions s.r.o._</sub></sup>
<!-- END_TF_DOCS -->