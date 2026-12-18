# ElasticEmail::BulkEmail

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **recipients** | [**Array&lt;BulkEmailRecipient&gt;**](BulkEmailRecipient.md) | The recipients. Each gets an email of their own and does not see the others. |  |
| **content** | [**EmailContent**](EmailContent.md) |  |  |
| **options** | [**EmailOptions**](EmailOptions.md) |  | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::BulkEmail.new(
  recipients: null,
  content: null,
  options: null
)
```

