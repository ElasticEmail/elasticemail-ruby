# ElasticEmail::ApiKeyDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | Name of the key, unique on the account, used in its path. |  |
| **access_levels** | [**Array&lt;AccessLevel&gt;**](AccessLevel.md) | Access levels the key holds. An operation the key calls is refused with forbidden unless the key holds the access level the operation names in x-access-level. |  |
| **created_at** | **Time** | When the key was created. |  |
| **last_used_at** | **Time** | When the key was last used, when it has been. | [optional] |
| **expires_at** | **Time** | When the key stops working, when it was given an expiry. A key without one works until it is deleted. | [optional] |
| **allowed_ip_ranges** | **Array&lt;String&gt;** | IP addresses and ranges (single address, CIDR or a-b range) the key can be used from. Empty when it can be used from any address. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ApiKeyDetails.new(
  name: null,
  access_levels: null,
  created_at: null,
  last_used_at: null,
  expires_at: null,
  allowed_ip_ranges: null
)
```

