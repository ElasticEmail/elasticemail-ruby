# ElasticEmail::MessageEventHistory

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message_id** | **String** | The message identifier that was read. |  |
| **transaction_id** | **String** | The transaction that sent this message, when retained event records identify it. | [optional] |
| **events** | [**Array&lt;MessageEvent&gt;**](MessageEvent.md) | Every retained public event for this recipient, in chronological order. |  |
| **event_horizon** | [**EventHorizon**](EventHorizon.md) |  |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::MessageEventHistory.new(
  message_id: null,
  transaction_id: null,
  events: null,
  event_horizon: null
)
```

