# ElasticEmail::DomainToUpdate

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **uses_verp** | **Boolean** | Whether bounces for this domain are returned to a VERP address rather than the sender. | [optional] |
| **custom_bounces_domain** | **String** | Domain that bounces are addressed to, e.g. bounces.example.com. Null leaves it unset. | [optional] |
| **is_custom_bounces_domain_default** | **Boolean** | Whether the custom bounces domain is used by default. | [optional] |
| **certificate_status** | [**DomainCertificateStatus**](DomainCertificateStatus.md) |  | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::DomainToUpdate.new(
  uses_verp: null,
  custom_bounces_domain: null,
  is_custom_bounces_domain_default: null,
  certificate_status: null
)
```

