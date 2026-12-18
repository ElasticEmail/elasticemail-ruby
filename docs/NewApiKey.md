# ElasticEmail::NewApiKey

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **token** | **String** | The key&#39;s secret, sent in the X-Auth-Token header to authenticate. Returned only in this response and never again: store it now. If it is lost, delete the key and create a new one. |  |
| **api_key** | [**ApiKeyDetails**](ApiKeyDetails.md) |  |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::NewApiKey.new(
  token: null,
  api_key: null
)
```

