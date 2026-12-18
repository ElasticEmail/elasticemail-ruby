# ElasticEmail::VerificationFile

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Identifier used by the file operations. |  |
| **file_name** | **String** | Original file name. |  |
| **source** | **String** | Extension of the uploaded file, without the dot. |  |
| **state** | [**VerificationFileState**](VerificationFileState.md) |  |  |
| **upload** | [**VerificationFileUpload**](VerificationFileUpload.md) |  | [optional] |
| **date_added** | **Time** | UTC time at which the file was uploaded. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::VerificationFile.new(
  id: null,
  file_name: null,
  source: null,
  state: null,
  upload: null,
  date_added: null
)
```

