# ElasticEmail::DomainDkimRecord

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **selector** | **String** | DKIM selector. |  |
| **host_name** | **String** | Fully qualified host name to create the TXT record under, e.g. api._domainkey.example.com. |  |
| **record_value** | **String** | Value of the TXT record. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::DomainDkimRecord.new(
  selector: null,
  host_name: null,
  record_value: null
)
```

