# ElasticEmail::ContactDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | The contact&#39;s email address. |  |
| **status** | [**ContactStatus**](ContactStatus.md) |  |  |
| **marketing_blocked_reason** | **String** | Why the contact&#39;s status stops marketing email, such as campaigns and automations; null when it does not. Only the status is considered here. When an email is sent, it can also be stopped by the account&#39;s block list, its plan, a remediation or the contact&#39;s score. | [optional] |
| **transactional_blocked_reason** | **String** | Why the contact&#39;s status stops transactional email; null when it does not. Only the status is considered here, as for marketing email. | [optional] |
| **first_name** | **String** | The contact&#39;s first name. | [optional] |
| **last_name** | **String** | The contact&#39;s last name. | [optional] |
| **custom_fields** | [**Array&lt;ContactCustomField&gt;**](ContactCustomField.md) | The contact&#39;s values for the account&#39;s custom contact fields. | [optional] |
| **consent** | [**ContactConsent**](ContactConsent.md) |  | [optional] |
| **source** | [**ContactSource**](ContactSource.md) |  |  |
| **source_info** | **String** | More about where the contact was added from, when recorded. | [optional] |
| **date_added** | **Time** | When the contact was added. | [optional] |
| **date_updated** | **Time** | When the contact was last changed. | [optional] |
| **status_change_date** | **Time** | When the contact&#39;s status last changed. | [optional] |
| **activity** | [**ContactActivity**](ContactActivity.md) |  | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ContactDetails.new(
  email: null,
  status: null,
  marketing_blocked_reason: null,
  transactional_blocked_reason: null,
  first_name: null,
  last_name: null,
  custom_fields: null,
  consent: null,
  source: null,
  source_info: null,
  date_added: null,
  date_updated: null,
  status_change_date: null,
  activity: null
)
```

