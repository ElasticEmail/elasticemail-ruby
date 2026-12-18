# ElasticEmail::DomainToAdd

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The domain name to send from, e.g. example.com. Without a protocol, port or path. |  |
| **set_as_default** | **Boolean** | Whether to make this domain the account&#39;s default sender. Applied once its SPF record verifies, not before. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::DomainToAdd.new(
  name: null,
  set_as_default: null
)
```

