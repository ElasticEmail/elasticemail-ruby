# ElasticEmail::CampaignRecipients

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **list_names** | **Array&lt;String&gt;** | Names of account lists to include or exclude. | [optional] |
| **segment_names** | **Array&lt;String&gt;** | Names of account segments to include or exclude. All Contacts selects every contact. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::CampaignRecipients.new(
  list_names: null,
  segment_names: null
)
```

