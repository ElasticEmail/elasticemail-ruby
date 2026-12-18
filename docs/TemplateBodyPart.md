# ElasticEmail::TemplateBodyPart

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_type** | [**TemplateBodyType**](TemplateBodyType.md) |  |  |
| **content** | **String** | The part&#39;s content. | [optional] |
| **charset** | **String** | Character set of the content, e.g. utf-8, when applicable. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::TemplateBodyPart.new(
  content_type: null,
  content: null,
  charset: null
)
```

