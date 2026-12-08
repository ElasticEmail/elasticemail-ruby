# ElasticEmail::SendingDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **delivery_reason** | **String** | Why your clients are receiving your emails. | [optional] |
| **smtp** | **String** | Address of SMTP server. | [optional] |
| **smtp_alternative** | **String** | Address of alternative SMTP server. | [optional] |
| **daily_send_limit** | **Integer** | Amount of emails Account can send daily | [optional] |
| **link_tracking** | **Boolean** | True, if you have enabled link tracking. Otherwise, false | [optional] |
| **content_transfer_encoding** | **String** | Type of content encoding | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::SendingDetails.new(
  delivery_reason: Reason,
  smtp: smtp.yourdomain.com,
  smtp_alternative: smtp2.yourdomain.com,
  daily_send_limit: 100000,
  link_tracking: true,
  content_transfer_encoding: Base64
)
```

