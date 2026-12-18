# ElasticEmail::EmailMessage

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message_id** | **String** | The email&#39;s message id. |  |
| **transaction_id** | **String** | The send it belongs to. |  |
| **from** | **String** | The sender. | [optional] |
| **envelope_from** | **String** | The envelope (return-path) sender. | [optional] |
| **to** | **String** | The recipient. |  |
| **subject** | **String** | The subject line. | [optional] |
| **body** | **String** | The body as HTML. | [optional] |
| **status** | [**EmailMessageStatus**](EmailMessageStatus.md) |  |  |
| **status_changed_at** | **Time** | When the status last changed. |  |
| **sent_at** | **Time** | When the email was sent, once it has been. | [optional] |
| **opened_at** | **Time** | When the email was first opened, if it has been. | [optional] |
| **clicked_at** | **Time** | When a link in the email was first clicked, if one has been. | [optional] |
| **error** | **String** | Why the email was not delivered, when it was not. | [optional] |
| **attachments** | [**Array&lt;EmailMessageAttachment&gt;**](EmailMessageAttachment.md) | The files the email carried. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::EmailMessage.new(
  message_id: null,
  transaction_id: null,
  from: null,
  envelope_from: null,
  to: null,
  subject: null,
  body: null,
  status: null,
  status_changed_at: null,
  sent_at: null,
  opened_at: null,
  clicked_at: null,
  error: null,
  attachments: null
)
```

