# ElasticEmail::ContactHistoryEvent

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **event_type** | [**ContactHistoryEventType**](ContactHistoryEventType.md) |  |  |
| **event_date** | **Time** | When it happened. |  |
| **channel_name** | **String** | The name of the channel or campaign of the email the event concerns, when there is one. | [optional] |
| **template_name** | **String** | The name of the template of the email the event concerns, when it is known. | [optional] |
| **ip_address** | **String** | The IP address the event came from, when recorded. | [optional] |
| **country** | **String** | The country the event came from, when known. | [optional] |
| **data** | **String** | More about the event, when recorded. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ContactHistoryEvent.new(
  event_type: null,
  event_date: null,
  channel_name: null,
  template_name: null,
  ip_address: null,
  country: null,
  data: null
)
```

