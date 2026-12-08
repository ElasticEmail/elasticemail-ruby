# ElasticEmail::IdentityDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **public_account_id** | **String** | Public key for limited access to your Account such as contact/add so you can use it safely on public websites. | [optional] |
| **is_sub** | **Boolean** | True, if Account is a Sub-Account. Otherwise, false | [optional] |
| **is_user** | **Boolean** |  | [optional] |
| **sub_accounts_count** | **Integer** | The number of Sub-Accounts this Account has. | [optional] |
| **status_number** | **Integer** | Number of status: 1 - Active | [optional] |
| **status_formatted** | **String** | Account status: Active | [optional] |
| **date_created** | **Time** | Creation date. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::IdentityDetails.new(
  public_account_id: EB3EBB7A-C20D-4D39-8F2F-5E6842F58E6F,
  is_sub: false,
  is_user: null,
  sub_accounts_count: 1,
  status_number: 1,
  status_formatted: Active,
  date_created: null
)
```

