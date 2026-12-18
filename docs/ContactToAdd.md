# ElasticEmail::ContactToAdd

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | The contact&#39;s email address. |  |
| **status** | [**ContactStatus**](ContactStatus.md) |  | [optional] |
| **first_name** | **String** | The contact&#39;s first name. | [optional] |
| **last_name** | **String** | The contact&#39;s last name. | [optional] |
| **custom_fields** | [**Array&lt;ContactCustomField&gt;**](ContactCustomField.md) | Values for the account&#39;s custom contact fields. Fields the account does not have are ignored. | [optional] |
| **consent** | [**ContactConsent**](ContactConsent.md) |  | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ContactToAdd.new(
  email: null,
  status: null,
  first_name: null,
  last_name: null,
  custom_fields: null,
  consent: null
)
```

