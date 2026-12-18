# ElasticEmail::StoredFile

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **file_name** | **String** | Name used to identify the file. |  |
| **size** | **Integer** | File size in bytes, when known. | [optional] |
| **date_added** | **Time** | When the file was added. |  |
| **expiration_date** | **Time** | When the file expires, or null when no expiry is set. | [optional] |
| **content_type** | **String** | Media type of the stored file. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::StoredFile.new(
  file_name: null,
  size: null,
  date_added: null,
  expiration_date: null,
  content_type: null
)
```

