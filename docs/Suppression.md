# ElasticEmail::Suppression

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | Suppressed email address. |  |
| **type** | [**SuppressionType**](SuppressionType.md) |  |  |
| **friendly_error_message** | **String** | Explanation recorded when the address was suppressed, when available. | [optional] |
| **error_code** | **Integer** | SMTP error code that caused a bounce, when available. | [optional] |
| **date_updated** | **Time** | When the suppression was last changed. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::Suppression.new(
  email: null,
  type: null,
  friendly_error_message: null,
  error_code: null,
  date_updated: null
)
```

