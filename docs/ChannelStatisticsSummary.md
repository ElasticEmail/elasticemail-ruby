# ElasticEmail::ChannelStatisticsSummary

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **channel_name** | **String** | Name of the channel or campaign these totals describe. |  |
| **recipients** | **Integer** | Total email recipients. |  |
| **email_total** | **Integer** | Total email recipients. |  |
| **delivered** | **Integer** | Recipients whose messages were delivered. |  |
| **bounced** | **Integer** | Recipients whose messages bounced. |  |
| **opened** | **Integer** | Messages opened by their recipients. |  |
| **clicked** | **Integer** | Messages with at least one tracked link click. |  |
| **unsubscribed** | **Integer** | Recipients who unsubscribed. |  |
| **complaints** | **Integer** | Messages reported as spam or abuse. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ChannelStatisticsSummary.new(
  channel_name: null,
  recipients: null,
  email_total: null,
  delivered: null,
  bounced: null,
  opened: null,
  clicked: null,
  unsubscribed: null,
  complaints: null
)
```

