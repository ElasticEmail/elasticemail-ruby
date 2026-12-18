# ElasticEmail::DomainTracking

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | [**DomainTrackingType**](DomainTrackingType.md) |  |  |
| **requested_type** | [**DomainTrackingType**](DomainTrackingType.md) |  | [optional] |
| **is_domain_valid** | **Boolean** | Whether the tracking (rewrite) domain resolves correctly. |  |
| **status** | [**DomainTrackingStatus**](DomainTrackingStatus.md) |  |  |
| **certificate** | [**DomainCertificate**](DomainCertificate.md) |  |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::DomainTracking.new(
  type: null,
  requested_type: null,
  is_domain_valid: null,
  status: null,
  certificate: null
)
```

