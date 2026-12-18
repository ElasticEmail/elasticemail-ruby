# ElasticEmail::ContactExport

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The export&#39;s id, which its status operation takes. |  |
| **download_url** | **String** | Where to download the file once the export&#39;s status is Ready. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ContactExport.new(
  id: null,
  download_url: null
)
```

