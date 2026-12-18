# ElasticEmail::ContactsToAdd

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **contacts** | [**Array&lt;ContactToAdd&gt;**](ContactToAdd.md) | The contacts, at most 1,000, each with its own email address. |  |
| **list_names** | **Array&lt;String&gt;** | Exact names of existing lists to add every contact to. Leave out to add the contacts to no list. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ContactsToAdd.new(
  contacts: null,
  list_names: null
)
```

