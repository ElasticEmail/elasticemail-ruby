# ElasticEmail::NewSmtpCredential

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **password** | **String** | The SMTP password, used with Name as the SMTP username. Returned only in this response and never again: store it now. If it is lost, delete the credential and create a new one. |  |
| **smtp_credential** | [**SmtpCredentialDetails**](SmtpCredentialDetails.md) |  |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::NewSmtpCredential.new(
  password: null,
  smtp_credential: null
)
```

