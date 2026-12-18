# ElasticEmail::EmailTransactionRecipients

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **pending** | **Array&lt;String&gt;** | Recipients still waiting to be sent or retried. |  |
| **delivered** | **Array&lt;String&gt;** | Recipients that were delivered. |  |
| **opened** | **Array&lt;String&gt;** | Recipients that opened the email. |  |
| **clicked** | **Array&lt;String&gt;** | Recipients that clicked a link. |  |
| **unsubscribed** | **Array&lt;String&gt;** | Recipients that unsubscribed. |  |
| **abuse_reports** | **Array&lt;String&gt;** | Recipients that reported the email as spam. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::EmailTransactionRecipients.new(
  pending: null,
  delivered: null,
  opened: null,
  clicked: null,
  unsubscribed: null,
  abuse_reports: null
)
```

