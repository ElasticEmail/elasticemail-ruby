# ElasticEmail::BillingDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **credit** | **Float** | Current credit in Account for Pay as you go plans.  | [optional] |
| **email_credits** | **Integer** | Amount of email credits | [optional] |
| **price_per_email** | **Float** | Amount of emails sent from this Account | [optional] |
| **account_payment_url** | **String** | URL for making payments. | [optional] |
| **auto_credit_status** | **String** | Status of automatic payments configuration. | [optional] |
| **auto_credit_level** | **Float** | When AutoCreditStatus is Enabled, the credit level that triggers the credit to be recharged. | [optional] |
| **auto_credit_amount** | **Float** | When AutoCreditStatus is Enabled, the amount of credit to be recharged. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::BillingDetails.new(
  credit: 1000,
  email_credits: 1000,
  price_per_email: 1000,
  account_payment_url: http://payments.yourdomain.com,
  auto_credit_status: Off,
  auto_credit_level: 100,
  auto_credit_amount: 500
)
```

