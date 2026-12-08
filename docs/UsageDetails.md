# ElasticEmail::UsageDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **reputation** | **Float** | Numeric reputation | [optional] |
| **total_emails_sent** | **Integer** | Amount of emails sent from this Account | [optional] |
| **monthly_emails_sent** | **Integer** | Amount of emails sent from this Account | [optional] |
| **verified_emails** | **Integer** |  | [optional] |
| **verification_limit** | **Integer** |  | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::UsageDetails.new(
  reputation: 100,
  total_emails_sent: 1000,
  monthly_emails_sent: 1000,
  verified_emails: null,
  verification_limit: null
)
```

