# ElasticEmail::SmtpCredentialChanges

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | New SMTP username, a valid email address no credential anywhere on Elastic Email uses yet. SMTP clients must be reconfigured with it. Left out or null keeps the current one. | [optional] |
| **expires_at** | **Time** | New expiry, in UTC, in the future. Left out or null keeps the current one; use RemoveExpiry to remove it. | [optional] |
| **remove_expiry** | **Boolean** | True to remove the expiry, so the credential works until it is deleted. Cannot be combined with ExpiresAt. | [optional] |
| **allowed_ip_ranges** | **Array&lt;String&gt;** | IP addresses and ranges the credential can be used from from now on, replacing the current ones. An empty list lets it be used from any address; left out or null keeps the current ones. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::SmtpCredentialChanges.new(
  name: null,
  expires_at: null,
  remove_expiry: null,
  allowed_ip_ranges: null
)
```

