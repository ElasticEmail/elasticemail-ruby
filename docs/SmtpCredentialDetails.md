# ElasticEmail::SmtpCredentialDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The SMTP username, an email address, unique across Elastic Email. Used in the credential&#39;s path. |  |
| **created_at** | **Time** | When the credential was created. |  |
| **last_used_at** | **Time** | When the credential was last used, when it has been. | [optional] |
| **expires_at** | **Time** | When the credential stops working, when it was given an expiry. | [optional] |
| **allowed_ip_ranges** | **Array&lt;String&gt;** | IP addresses and ranges (single address, CIDR or a-b range) the credential can be used from. Empty when it can be used from any address. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::SmtpCredentialDetails.new(
  name: null,
  created_at: null,
  last_used_at: null,
  expires_at: null,
  allowed_ip_ranges: null
)
```

