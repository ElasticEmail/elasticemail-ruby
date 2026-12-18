# ElasticEmail::ContactActivity

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **total_sent** | **Integer** | How many emails were sent to the contact. |  |
| **total_failed** | **Integer** | How many emails to the contact failed. |  |
| **total_opened** | **Integer** | How many times the contact opened an email. |  |
| **total_clicked** | **Integer** | How many times the contact clicked a link in an email. |  |
| **last_sent** | **Time** | When an email was last sent to the contact. | [optional] |
| **last_opened** | **Time** | When the contact last opened an email. | [optional] |
| **last_clicked** | **Time** | When the contact last clicked a link in an email. | [optional] |
| **last_failed** | **Time** | When an email to the contact last failed. | [optional] |
| **last_ip** | **String** | The IP address of the contact&#39;s last open or click. | [optional] |
| **error_code** | **Integer** | The error code of the last failed email, when recorded. | [optional] |
| **friendly_error_message** | **String** | A readable description of the last failure, when recorded. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ContactActivity.new(
  total_sent: null,
  total_failed: null,
  total_opened: null,
  total_clicked: null,
  last_sent: null,
  last_opened: null,
  last_clicked: null,
  last_failed: null,
  last_ip: null,
  error_code: null,
  friendly_error_message: null
)
```

