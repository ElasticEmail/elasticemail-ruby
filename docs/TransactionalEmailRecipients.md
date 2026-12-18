# ElasticEmail::TransactionalEmailRecipients

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **to** | **Array&lt;String&gt;** | Addresses the email is sent to, e.g. anna@example.org. At least one is required. |  |
| **cc** | **Array&lt;String&gt;** | Addresses copied in, visible to every recipient. | [optional] |
| **bcc** | **Array&lt;String&gt;** | Addresses copied in without the other recipients seeing them. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::TransactionalEmailRecipients.new(
  to: null,
  cc: null,
  bcc: null
)
```

