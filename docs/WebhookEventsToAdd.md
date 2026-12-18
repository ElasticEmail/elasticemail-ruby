# ElasticEmail::WebhookEventsToAdd

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sent** | **Boolean** | An email was delivered. | [optional] |
| **opened** | **Boolean** | A recipient opened an email. | [optional] |
| **clicked** | **Boolean** | A recipient clicked a link in an email. | [optional] |
| **unsubscribed** | **Boolean** | A recipient unsubscribed. | [optional] |
| **abuse_report** | **Boolean** | A recipient reported an email as spam. | [optional] |
| **error** | **Boolean** | An email could not be delivered. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::WebhookEventsToAdd.new(
  sent: null,
  opened: null,
  clicked: null,
  unsubscribed: null,
  abuse_report: null,
  error: null
)
```

