# ElasticEmail::SubaccountToAdd

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | The email address for the new subaccount. |  |
| **password** | **String** | The initial password for the new subaccount. |  |
| **send_activation** | **Boolean** | Whether to send an activation email. Defaults to false. | [optional] |
| **email_settings** | [**EmailSettingsChanges**](EmailSettingsChanges.md) |  | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::SubaccountToAdd.new(
  email: null,
  password: null,
  send_activation: null,
  email_settings: null
)
```

