# ElasticEmail::TemplateDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **template_type** | [**TemplateType**](TemplateType.md) |  |  |
| **name** | **String** | The unique template name on this account. |  |
| **date_added** | **Time** | When the template was created. |  |
| **subject** | **String** | The email subject, when one is set. | [optional] |
| **body** | [**Array&lt;TemplateBodyPart&gt;**](TemplateBodyPart.md) | The HTML, CSS, plain-text and AMP body parts, when set. | [optional] |
| **template_scope** | [**TemplateScope**](TemplateScope.md) |  |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::TemplateDetails.new(
  template_type: null,
  name: null,
  date_added: null,
  subject: null,
  body: null,
  template_scope: null
)
```

