# ElasticEmail::Api5Poll

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **operation** | [**Api5Operation**](Api5Operation.md) |  |  |
| **after_seconds** | **Integer** |  |  |
| **max_attempts** | **Integer** |  |  |
| **until_state** | [**Api5State**](Api5State.md) |  | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::Api5Poll.new(
  operation: null,
  after_seconds: null,
  max_attempts: null,
  until_state: null
)
```

