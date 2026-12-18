# ElasticEmail::CampaignOptions

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **delivery_optimization** | [**CampaignDeliveryOptimization**](CampaignDeliveryOptimization.md) |  | [optional] |
| **track_opens** | **Boolean** | Whether open tracking is enabled. Null uses the account default. | [optional] |
| **track_clicks** | **Boolean** | Whether click tracking is enabled. Null uses the account default. | [optional] |
| **schedule_for** | **Time** | UTC date and time to send this campaign, when scheduled. | [optional] |
| **trigger_frequency** | **Float** | Minutes between recurring sends. Defaults to 0 when omitted. | [optional] |
| **trigger_count** | **Integer** | Number of recurring sends. Defaults to 1 when omitted. | [optional] |
| **split_options** | [**CampaignSplitOptions**](CampaignSplitOptions.md) |  | [optional] |
| **send_at_local_time** | **Boolean** | Whether each recipient receives the email at its local time. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::CampaignOptions.new(
  delivery_optimization: null,
  track_opens: null,
  track_clicks: null,
  schedule_for: null,
  trigger_frequency: null,
  trigger_count: null,
  split_options: null,
  send_at_local_time: null
)
```

