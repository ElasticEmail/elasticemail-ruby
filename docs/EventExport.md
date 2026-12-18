# ElasticEmail::EventExport

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Identifier used to retrieve the export status. |  |
| **download_url** | **String** | Direct URL to download the export after its status becomes Ready. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::EventExport.new(
  id: null,
  download_url: null
)
```

