# ElasticEmail::DomainBounces

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **uses_verp** | **Boolean** | Whether bounces are tracked with VERP addresses. |  |
| **custom_domain** | **String** | Custom domain bounces are returned to, if set. | [optional] |
| **is_custom_domain_default** | **Boolean** | Whether the custom bounce domain is the account default. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::DomainBounces.new(
  uses_verp: null,
  custom_domain: null,
  is_custom_domain_default: null
)
```

