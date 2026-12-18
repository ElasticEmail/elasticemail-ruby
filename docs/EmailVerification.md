# ElasticEmail::EmailVerification

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account** | **String** | Local part of the verified address. |  |
| **domain** | **String** | Domain part of the verified address. |  |
| **email** | **String** | Full address that was verified. |  |
| **suggested_spelling** | **String** | Suggested correction when the address may contain a spelling mistake. | [optional] |
| **disposable** | **Boolean** | Whether the address has a temporary domain. |  |
| **role** | **Boolean** | Whether the address is a role address, such as info@. |  |
| **reason** | **String** | Reasons contributing to the verification result. |  |
| **date_added** | **Time** | UTC time at which the verification was recorded. |  |
| **result** | [**EmailVerificationStatus**](EmailVerificationStatus.md) |  |  |
| **predicted_score** | **Float** | Predicted deliverability score. |  |
| **predicted_status** | [**EmailPredictedVerificationStatus**](EmailPredictedVerificationStatus.md) |  |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::EmailVerification.new(
  account: null,
  domain: null,
  email: null,
  suggested_spelling: null,
  disposable: null,
  role: null,
  reason: null,
  date_added: null,
  result: null,
  predicted_score: null,
  predicted_status: null
)
```

