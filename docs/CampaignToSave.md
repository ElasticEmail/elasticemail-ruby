# ElasticEmail::CampaignToSave

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | Campaign name. It is required when creating; on an update it must be omitted or equal the path name, because v5 does not rename campaigns. | [optional] |
| **status** | [**CampaignStatus**](CampaignStatus.md) |  |  |
| **recipients** | [**CampaignRecipients**](CampaignRecipients.md) |  |  |
| **excluded_recipients** | [**CampaignRecipients**](CampaignRecipients.md) |  | [optional] |
| **options** | [**CampaignOptions**](CampaignOptions.md) |  | [optional] |
| **content** | [**Array&lt;CampaignContent&gt;**](CampaignContent.md) | Email content variants. At least one item is required. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::CampaignToSave.new(
  name: null,
  status: null,
  recipients: null,
  excluded_recipients: null,
  options: null,
  content: null
)
```

