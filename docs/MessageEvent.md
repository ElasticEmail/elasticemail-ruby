# ElasticEmail::MessageEvent

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | [**EventType**](EventType.md) |  |  |
| **date** | **Time** | UTC time at which the event was recorded. |  |
| **next_try_on** | **Time** | UTC time at which a temporarily failed delivery will be retried. | [optional] |
| **message** | **String** | Error or bounce detail when the event includes one. | [optional] |
| **to** | **String** | Recipient address associated with the event. | [optional] |
| **message_category** | [**EventMessageCategory**](EventMessageCategory.md) |  | [optional] |
| **ip_address** | **String** | Sending IP address, when the event records one. | [optional] |
| **pool_name** | **String** | Name of the sending pool, when the event records one. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::MessageEvent.new(
  type: null,
  date: null,
  next_try_on: null,
  message: null,
  to: null,
  message_category: null,
  ip_address: null,
  pool_name: null
)
```

