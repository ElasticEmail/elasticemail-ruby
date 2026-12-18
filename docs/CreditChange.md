# ElasticEmail::CreditChange

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **credits** | **Integer** | The positive or negative number of credits to apply. |  |
| **notes** | **String** | An optional note recorded with the change. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::CreditChange.new(
  credits: null,
  notes: null
)
```

