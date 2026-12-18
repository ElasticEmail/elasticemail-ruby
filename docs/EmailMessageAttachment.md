# ElasticEmail::EmailMessageAttachment

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **file_name** | **String** | The file&#39;s name. |  |
| **content_type** | **String** | The file&#39;s content type, when known. | [optional] |
| **size** | **Integer** | The file&#39;s size in bytes, when known. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::EmailMessageAttachment.new(
  file_name: null,
  content_type: null,
  size: null
)
```

