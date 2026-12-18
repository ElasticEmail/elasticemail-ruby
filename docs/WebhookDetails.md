# ElasticEmail::WebhookDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Identifier of the webhook, a UUID, used in its path and sent with every signed notification as X-ElasticEmail-Webhook-Id. |  |
| **name** | **String** | Name the webhook is listed under, when it was given one. | [optional] |
| **url** | **String** | Endpoint the notifications are sent to. |  |
| **is_enabled** | **Boolean** | Whether notifications are sent. A disabled webhook keeps its settings and sends nothing. |  |
| **events** | [**WebhookEvents**](WebhookEvents.md) |  |  |
| **notify_once_per_email** | **Boolean** | Whether only the first occurrence of each event is sent for an email, rather than every occurrence. |  |
| **signing_enabled** | **Boolean** | Whether every request carries an HMAC-SHA256 signature made with the webhook&#39;s signing secret. Chosen when the webhook is added and cannot be changed. |  |
| **delivery_method** | [**WebhookDelivery**](WebhookDelivery.md) |  |  |
| **signing_secret** | **String** | Secret the signatures are made with. Present only in the response that adds a signed webhook and in the one that rotates its secret, and never returned again: store it when it is returned. | [optional] |
| **created_at** | **Time** | When the webhook was added, when known. | [optional] |
| **updated_at** | **Time** | When the webhook was last changed, when it has been. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::WebhookDetails.new(
  id: null,
  name: null,
  url: null,
  is_enabled: null,
  events: null,
  notify_once_per_email: null,
  signing_enabled: null,
  delivery_method: null,
  signing_secret: null,
  created_at: null,
  updated_at: null
)
```

