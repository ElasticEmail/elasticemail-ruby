# ElasticEmail::WebhookEvents

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sent** | **Boolean** | An email was delivered. |  |
| **opened** | **Boolean** | A recipient opened an email. |  |
| **clicked** | **Boolean** | A recipient clicked a link in an email. |  |
| **unsubscribed** | **Boolean** | A recipient unsubscribed. |  |
| **abuse_report** | **Boolean** | A recipient reported an email as spam. |  |
| **error** | **Boolean** | An email could not be delivered. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::WebhookEvents.new(
  sent: null,
  opened: null,
  clicked: null,
  unsubscribed: null,
  abuse_report: null,
  error: null
)
```

