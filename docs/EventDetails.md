# ElasticEmail::EventDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **transaction_id** | **String** | Transaction identifier of the send that produced this event. |  |
| **message_id** | **String** | Message identifier for the recipient that produced this event. |  |
| **from** | **String** | Sender email address, when retained in the delivery log. |  |
| **to** | **String** | Recipient email address, when retained in the delivery log. |  |
| **subject** | **String** | Email subject, when retained in the delivery log. |  |
| **type** | [**EventType**](EventType.md) |  |  |
| **date** | **Time** | UTC timestamp at which the event was recorded. |  |
| **channel_name** | **String** | Name of the channel that sent the message, when one was recorded. |  |
| **message_category** | [**EventMessageCategory**](EventMessageCategory.md) |  | [optional] |
| **next_try_on** | **Time** | UTC timestamp at which a temporarily failed delivery will be retried. | [optional] |
| **message** | **String** | Error or bounce detail, when the event includes one. |  |
| **ip_address** | **String** | Sending IP address, when the event records one. |  |
| **pool_name** | **String** | Name of the sending IP pool, when the event records one. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::EventDetails.new(
  transaction_id: null,
  message_id: null,
  from: null,
  to: null,
  subject: null,
  type: null,
  date: null,
  channel_name: null,
  message_category: null,
  next_try_on: null,
  message: null,
  ip_address: null,
  pool_name: null
)
```

