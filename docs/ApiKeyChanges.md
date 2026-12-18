# ElasticEmail::ApiKeyChanges

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | New name, unique among the account&#39;s keys. Left out or null keeps the current one. | [optional] |
| **access_levels** | [**Array&lt;AccessLevel&gt;**](AccessLevel.md) | Access levels the key holds from now on, replacing the current ones. Left out or null keeps the current ones. Give either AccessLevels or Preset, not both. | [optional] |
| **preset** | [**ApiKeyPreset**](ApiKeyPreset.md) |  | [optional] |
| **expires_at** | **Time** | New expiry, in UTC, in the future. Left out or null keeps the current one; use RemoveExpiry to remove it. | [optional] |
| **remove_expiry** | **Boolean** | True to remove the expiry, so the key works until it is deleted. Cannot be combined with ExpiresAt. | [optional] |
| **allowed_ip_ranges** | **Array&lt;String&gt;** | IP addresses and ranges the key can be used from from now on, replacing the current ones. An empty list lets the key be used from any address; left out or null keeps the current ones. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ApiKeyChanges.new(
  name: null,
  access_levels: null,
  preset: null,
  expires_at: null,
  remove_expiry: null,
  allowed_ip_ranges: null
)
```

