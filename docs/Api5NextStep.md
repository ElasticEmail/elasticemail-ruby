# ElasticEmail::Api5NextStep

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **actor** | [**Api5Actor**](Api5Actor.md) |  |  |
| **title** | **String** |  |  |
| **operation** | [**Api5Operation**](Api5Operation.md) |  | [optional] |
| **dns_record** | [**Api5DnsRecord**](Api5DnsRecord.md) |  | [optional] |
| **request_body** | [**Api5RequestBody**](Api5RequestBody.md) |  | [optional] |
| **clears** | **Array&lt;String&gt;** |  |  |
| **documentation_url** | **String** |  | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::Api5NextStep.new(
  id: null,
  actor: null,
  title: null,
  operation: null,
  dns_record: null,
  request_body: null,
  clears: null,
  documentation_url: null
)
```

