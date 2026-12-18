# ElasticEmail::TemplateCategoryItem

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The template name. |  |
| **template_type** | [**TemplateType**](TemplateType.md) |  |  |
| **date_added** | **Time** | When the template was created. |  |
| **subject** | **String** | The subject, if any. | [optional] |
| **template_scope** | [**ListedTemplateScope**](ListedTemplateScope.md) |  |  |
| **is_public** | **Boolean** | Whether this record belongs to the selected gallery rather than the account. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::TemplateCategoryItem.new(
  name: null,
  template_type: null,
  date_added: null,
  subject: null,
  template_scope: null,
  is_public: null
)
```

