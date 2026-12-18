# ElasticEmail::EmailRecipientFailure

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **address** | **String** | The recipient&#39;s address. |  |
| **reason** | [**EmailFailureReason**](EmailFailureReason.md) |  |  |
| **error** | **String** | The explanation Elastic Email recorded, when there is one. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::EmailRecipientFailure.new(
  address: null,
  reason: null,
  error: null
)
```

