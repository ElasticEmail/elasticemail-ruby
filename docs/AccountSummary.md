# ElasticEmail::AccountSummary

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **public_account_id** | **String** | Public key for limited access to your Account such as contact/add so you can use it safely on public websites. | [optional] |
| **email** | **String** | Proper email address. | [optional] |
| **is_subaccount** | **Boolean** | True, if this Account is a Sub-Account. Otherwise, false | [optional] |
| **is_current_account** | **Boolean** |  | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::AccountSummary.new(
  public_account_id: EB3EBB7A-C20D-4D39-8F2F-5E6842F58E6F,
  email: mail@example.com,
  is_subaccount: true,
  is_current_account: null
)
```

