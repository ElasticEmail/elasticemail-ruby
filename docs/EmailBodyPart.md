# ElasticEmail::EmailBodyPart

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_type** | [**EmailBodyType**](EmailBodyType.md) |  |  |
| **content** | **String** | The part&#39;s content. | [optional] |
| **charset** | **String** | Character set of the content, e.g. utf-8. Leave it out for the default. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::EmailBodyPart.new(
  content_type: null,
  content: null,
  charset: null
)
```

