# ElasticEmail::ContactSelectionByRule

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **rule** | **String** | The rule that selects the contacts, with at least one complete condition (a field, an operator and a value), such as Status &#x3D; Active. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ContactSelectionByRule.new(
  rule: null
)
```

