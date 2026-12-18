# ElasticEmail::DomainDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The domain name, e.g. example.com. |  |
| **is_default** | **Boolean** | Whether the account&#39;s default sender uses this domain. |  |
| **requires_verification** | **Boolean** | True while SPF, DKIM or the tracking domain still fail verification; emails from the domain may be delivered poorly until fixed. |  |
| **has_ever_been_verified** | **Boolean** | Whether the domain passed verification at least once. |  |
| **dns** | [**DomainDnsChecks**](DomainDnsChecks.md) |  |  |
| **dkim_record** | [**DomainDkimRecord**](DomainDkimRecord.md) |  | [optional] |
| **tracking** | [**DomainTracking**](DomainTracking.md) |  |  |
| **bounces** | [**DomainBounces**](DomainBounces.md) |  |  |
| **is_marked_for_deletion** | **Boolean** | Whether the domain&#39;s HTTPS tracking is scheduled for removal. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::DomainDetails.new(
  name: null,
  is_default: null,
  requires_verification: null,
  has_ever_been_verified: null,
  dns: null,
  dkim_record: null,
  tracking: null,
  bounces: null,
  is_marked_for_deletion: null
)
```

