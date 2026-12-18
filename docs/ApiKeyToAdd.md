# ElasticEmail::ApiKeyToAdd

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | Name to create the key under, unique among the account&#39;s keys, at most 100 characters and without /, \\, tab or line feed. |  |
| **access_levels** | [**Array&lt;AccessLevel&gt;**](AccessLevel.md) | Access levels to grant. Each must be on the account&#39;s plan and held by the key making this call. SendSmtp cannot be granted to an API key: create an SMTP credential for that. | [optional] |
| **preset** | [**ApiKeyPreset**](ApiKeyPreset.md) |  | [optional] |
| **expires_at** | **Time** | When the key stops working, in UTC; it must be in the future. Left out, the key works until it is deleted. | [optional] |
| **allowed_ip_ranges** | **Array&lt;String&gt;** | IP addresses and ranges (single address, CIDR or a-b range) the key can be used from. Left out or empty, the key can be used from any address. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ApiKeyToAdd.new(
  name: null,
  access_levels: null,
  preset: null,
  expires_at: null,
  allowed_ip_ranges: null
)
```

