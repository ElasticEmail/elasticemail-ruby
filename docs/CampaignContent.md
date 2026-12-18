# ElasticEmail::CampaignContent

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **pool_name** | **String** | Account pool used to send this content, when one is selected. | [optional] |
| **from** | **String** | Verified sender address, optionally with a display name. |  |
| **reply_to** | **String** | Reply-to address, optionally with a display name. | [optional] |
| **subject** | **String** | Email subject line. | [optional] |
| **template_name** | **String** | Existing template name to apply, when one is selected. | [optional] |
| **attach_files** | **Array&lt;String&gt;** | Previously uploaded files to include as attachments. | [optional] |
| **utm** | [**CampaignUtm**](CampaignUtm.md) |  | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::CampaignContent.new(
  pool_name: null,
  from: null,
  reply_to: null,
  subject: null,
  template_name: null,
  attach_files: null,
  utm: null
)
```

