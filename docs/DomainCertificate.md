# ElasticEmail::DomainCertificate

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | [**DomainCertificateStatus**](DomainCertificateStatus.md) |  |  |
| **expires_at** | **Time** | When the certificate expires, if one is installed. | [optional] |
| **error** | **String** | Why installing the certificate failed, when Status is Failed. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::DomainCertificate.new(
  status: null,
  expires_at: null,
  error: null
)
```

