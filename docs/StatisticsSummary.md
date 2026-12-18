# ElasticEmail::StatisticsSummary

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **recipients** | **Integer** | Total recipients across email and SMS sends. |  |
| **email_total** | **Integer** | Total email recipients. |  |
| **sms_total** | **Integer** | Total SMS recipients. |  |
| **delivered** | **Integer** | Recipients whose messages were delivered. |  |
| **bounced** | **Integer** | Recipients whose messages bounced, excluding messages not delivered or manually cancelled. |  |
| **in_progress** | **Integer** | Recipients with messages still being processed. |  |
| **opened** | **Integer** | Messages opened by their recipients. |  |
| **clicked** | **Integer** | Messages with at least one tracked link click. |  |
| **unsubscribed** | **Integer** | Recipients who unsubscribed. |  |
| **complaints** | **Integer** | Messages reported as spam or abuse. |  |
| **inbound** | **Integer** | Inbound messages received by the account. |  |
| **manual_cancel** | **Integer** | Messages manually cancelled before delivery. |  |
| **not_delivered** | **Integer** | Messages not delivered for reasons other than a bounce. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::StatisticsSummary.new(
  recipients: null,
  email_total: null,
  sms_total: null,
  delivered: null,
  bounced: null,
  in_progress: null,
  opened: null,
  clicked: null,
  unsubscribed: null,
  complaints: null,
  inbound: null,
  manual_cancel: null,
  not_delivered: null
)
```

