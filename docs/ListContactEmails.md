# ElasticEmail::ListContactEmails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **emails** | **Array&lt;String&gt;** | Addresses of the contacts, at least one and at most 1,000. Addresses that differ only in letter case count as one. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ListContactEmails.new(
  emails: [&quot;john.doe@sample.com&quot;]
)
```

