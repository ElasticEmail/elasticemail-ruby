# ElasticEmail::ContactImport

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **file_name** | **String** | The name of the file imported, for a file sent with the request. | [optional] |
| **file_url** | **String** | The URL the file is downloaded from, for an import from a URL. | [optional] |
| **list_name** | **String** | The list the contacts are added to, when one was given. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ContactImport.new(
  file_name: null,
  file_url: null,
  list_name: null
)
```

