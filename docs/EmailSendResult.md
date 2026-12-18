# ElasticEmail::EmailSendResult

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **transaction_id** | **String** | Identifies the send; read what happened to it with the status operation. |  |
| **message_id** | **String** | Identifies the email itself, when the send has exactly one recipient; absent otherwise. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::EmailSendResult.new(
  transaction_id: null,
  message_id: null
)
```

