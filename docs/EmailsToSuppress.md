# ElasticEmail::EmailsToSuppress

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **emails** | **Array&lt;String&gt;** | Email addresses to suppress. A request may contain at most 1,000. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::EmailsToSuppress.new(
  emails: null
)
```

