# ElasticEmail::SubaccountCreated

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **subaccount** | [**SubaccountDetails**](SubaccountDetails.md) |  |  |
| **api_key** | **String** | The API key created for the subaccount. Store it securely. API v5 does not provide an operation to read it again; legacy API operations may still return the same key. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::SubaccountCreated.new(
  subaccount: null,
  api_key: null
)
```

