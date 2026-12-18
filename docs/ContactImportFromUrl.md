# ElasticEmail::ContactImportFromUrl

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **file_url** | **String** | The http or https URL of a CSV file, or of a ZIP archive holding one. It must lead to a public internet address, not a private, loopback or other internal one. |  |
| **list_name** | **String** | The exact name of an existing list to add the contacts to. Leave out to add them to no list. | [optional] |
| **encoding_name** | **String** | The file&#39;s text encoding, such as utf-8 or iso-8859-1; utf-8 when left out. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ContactImportFromUrl.new(
  file_url: null,
  list_name: null,
  encoding_name: null
)
```

