# ElasticEmail::CampaignDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The campaign&#39;s unique name. |  |
| **status** | [**CampaignStatus**](CampaignStatus.md) |  |  |
| **recipients** | [**CampaignRecipients**](CampaignRecipients.md) |  |  |
| **excluded_recipients** | [**CampaignRecipients**](CampaignRecipients.md) |  | [optional] |
| **options** | [**CampaignOptions**](CampaignOptions.md) |  |  |
| **content** | [**Array&lt;CampaignContent&gt;**](CampaignContent.md) | Email content variants. Multiple variants create a split campaign. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::CampaignDetails.new(
  name: null,
  status: null,
  recipients: null,
  excluded_recipients: null,
  options: null,
  content: null
)
```

