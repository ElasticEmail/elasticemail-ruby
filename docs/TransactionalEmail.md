# ElasticEmail::TransactionalEmail

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **recipients** | [**TransactionalEmailRecipients**](TransactionalEmailRecipients.md) |  |  |
| **content** | [**EmailContent**](EmailContent.md) |  |  |
| **options** | [**EmailOptions**](EmailOptions.md) |  | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::TransactionalEmail.new(
  recipients: null,
  content: null,
  options: null
)
```

