# ElasticEmail::ContactDeletions

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **contacts** | [**Array&lt;ContactDeletion&gt;**](ContactDeletion.md) | One entry for each address given, in the order given. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ContactDeletions.new(
  contacts: null
)
```

