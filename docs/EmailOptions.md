# ElasticEmail::EmailOptions

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **delay_minutes** | **Integer** | How many minutes to hold the email before sending it, at most 50400 (35 days). Leave it out to send now. | [optional] |
| **pool_name** | **String** | Name of the account&#39;s IP pool to send through. | [optional] |
| **channel_name** | **String** | Name of the channel the send is reported under. | [optional] |
| **encoding** | [**EmailEncoding**](EmailEncoding.md) |  | [optional] |
| **track_opens** | **Boolean** | Whether opens are tracked. Leave it out for the account&#39;s setting; only some accounts may turn it off. | [optional] |
| **track_clicks** | **Boolean** | Whether clicks are tracked. Leave it out for the account&#39;s setting; only some accounts may turn it off. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::EmailOptions.new(
  delay_minutes: null,
  pool_name: null,
  channel_name: null,
  encoding: null,
  track_opens: null,
  track_clicks: null
)
```

