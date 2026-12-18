# ElasticEmail::VerificationFileDownload

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Identifier of the completed verification file. |  |
| **file_name** | **String** | Name suggested to a browser when saving the ZIP file. |  |
| **content_type** | **String** | Media type of the downloaded file. |  |
| **download_url** | **String** | Direct URL of the ZIP file. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::VerificationFileDownload.new(
  id: null,
  file_name: null,
  content_type: null,
  download_url: null
)
```

