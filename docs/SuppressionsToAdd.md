# ElasticEmail::SuppressionsToAdd

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **emails** | **Array&lt;String&gt;** | Email addresses to suppress. A request may contain at most 1,000. |  |
| **type** | [**SuppressionType**](SuppressionType.md) |  |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::SuppressionsToAdd.new(
  emails: null,
  type: null
)
```

