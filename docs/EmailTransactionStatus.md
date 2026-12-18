# ElasticEmail::EmailTransactionStatus

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **transaction_id** | **String** | The send&#39;s transaction id. |  |
| **progress** | [**EmailTransactionProgress**](EmailTransactionProgress.md) |  |  |
| **recipient_count** | **Integer** | How many recipients the send has. |  |
| **pending_count** | **Integer** | How many emails are still waiting to be sent or retried. |  |
| **delivered_count** | **Integer** | How many emails were delivered. |  |
| **failed_count** | **Integer** | How many emails were not delivered; Failed says which and why. |  |
| **opened_count** | **Integer** | How many delivered emails were opened. |  |
| **clicked_count** | **Integer** | How many delivered emails had a link clicked. |  |
| **unsubscribed_count** | **Integer** | How many recipients unsubscribed. |  |
| **abuse_report_count** | **Integer** | How many recipients reported the email as spam. |  |
| **failed** | [**Array&lt;EmailRecipientFailure&gt;**](EmailRecipientFailure.md) | Every recipient that was not delivered, and why. Empty when there is none. |  |
| **recipients** | [**EmailTransactionRecipients**](EmailTransactionRecipients.md) |  | [optional] |
| **message_ids** | **Array&lt;String&gt;** | The message id of every email in the send, when includeMessageIds was asked for. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::EmailTransactionStatus.new(
  transaction_id: null,
  progress: null,
  recipient_count: null,
  pending_count: null,
  delivered_count: null,
  failed_count: null,
  opened_count: null,
  clicked_count: null,
  unsubscribed_count: null,
  abuse_report_count: null,
  failed: null,
  recipients: null,
  message_ids: null
)
```

