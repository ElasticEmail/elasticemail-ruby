# ElasticEmail::ListDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The list&#39;s name, unique among the account&#39;s lists and segments. |  |
| **public_list_id** | **String** | The list&#39;s public identifier, which sign-up forms and unsubscribe pages use to refer to the list. | [optional] |
| **date_added** | **Time** | When the list was created. |  |
| **allow_unsubscribe** | **Boolean** | Whether the unsubscribe page lets a recipient leave only this list, rather than unsubscribe from all email. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ListDetails.new(
  name: null,
  public_list_id: null,
  date_added: null,
  allow_unsubscribe: null
)
```

