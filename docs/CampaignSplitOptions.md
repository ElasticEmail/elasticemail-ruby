# ElasticEmail::CampaignSplitOptions

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **optimize_for** | [**CampaignSplitOptimization**](CampaignSplitOptimization.md) |  | [optional] |
| **optimize_period_minutes** | **Integer** | Minutes to measure variants before choosing the winner. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::CampaignSplitOptions.new(
  optimize_for: null,
  optimize_period_minutes: null
)
```

