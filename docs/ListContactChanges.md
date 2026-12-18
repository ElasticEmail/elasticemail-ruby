# ElasticEmail::ListContactChanges

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **list** | [**ListDetails**](ListDetails.md) |  |  |
| **contacts** | [**Array&lt;ListContactChange&gt;**](ListContactChange.md) | One entry for each address given, in the order given; empty when none was given. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ListContactChanges.new(
  list: null,
  contacts: null
)
```

