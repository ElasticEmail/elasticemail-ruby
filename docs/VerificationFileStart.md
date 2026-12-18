# ElasticEmail::VerificationFileStart

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Identifier used to poll the verification file. |  |
| **state** | [**VerificationFileState**](VerificationFileState.md) |  |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::VerificationFileStart.new(
  id: null,
  state: null
)
```

