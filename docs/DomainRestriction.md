# ElasticEmail::DomainRestriction

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The domain that was checked. |  |
| **is_restricted** | **Boolean** | Whether the domain is a free provider or otherwise not allowed as a sending domain. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::DomainRestriction.new(
  name: null,
  is_restricted: null
)
```

