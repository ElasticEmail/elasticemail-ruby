# ElasticEmail::SubaccountDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **public_account_id** | **String** | The public identifier of the subaccount. |  |
| **email** | **String** | The subaccount&#39;s email address. |  |
| **status** | [**SubaccountStatus**](SubaccountStatus.md) |  |  |
| **email_credits** | **Integer** | The number of email credits available to the subaccount. |  |
| **total_emails_sent** | **Integer** | The total number of emails sent by the subaccount. |  |
| **contacts_count** | **Integer** | The number of contacts stored by the subaccount. |  |
| **last_activity** | **Time** | The most recent account activity. |  |
| **reputation** | **Float** | The subaccount&#39;s reputation score. |  |
| **email_settings** | [**EmailSettings**](EmailSettings.md) |  |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::SubaccountDetails.new(
  public_account_id: null,
  email: null,
  status: null,
  email_credits: null,
  total_emails_sent: null,
  contacts_count: null,
  last_activity: null,
  reputation: null,
  email_settings: null
)
```

