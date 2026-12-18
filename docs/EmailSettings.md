# ElasticEmail::EmailSettings

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **requires_email_credits** | **Boolean** | Whether the subaccount requires email credits to send. |  |
| **monthly_refill_credits** | **Integer** | Credits refilled each month. |  |
| **daily_send_limit** | **Integer** | Maximum messages sent per day. |  |
| **email_size_limit** | **Integer** | Maximum email size in megabytes. |  |
| **max_contacts** | **Integer** | Maximum contacts, or zero to use the parent&#39;s limit. |  |
| **enable_private_ip_purchase** | **Boolean** | Whether the subaccount may purchase a private IP. |  |
| **pool_name** | **String** | The sending pool name. |  |
| **valid_sender_domain_only** | **Boolean** | Whether sending requires a verified sender domain. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::EmailSettings.new(
  requires_email_credits: null,
  monthly_refill_credits: null,
  daily_send_limit: null,
  email_size_limit: null,
  max_contacts: null,
  enable_private_ip_purchase: null,
  pool_name: null,
  valid_sender_domain_only: null
)
```

