# ElasticEmail::WebhooksApi

All URIs are relative to *https://api.elasticemail.com/v5*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**webhooks_by_webhookid_delete**](WebhooksApi.md#webhooks_by_webhookid_delete) | **DELETE** /webhooks/{webhookId} | Delete Webhook |
| [**webhooks_by_webhookid_get**](WebhooksApi.md#webhooks_by_webhookid_get) | **GET** /webhooks/{webhookId} | Load Webhook |
| [**webhooks_by_webhookid_patch**](WebhooksApi.md#webhooks_by_webhookid_patch) | **PATCH** /webhooks/{webhookId} | Update Webhook |
| [**webhooks_by_webhookid_secret_rotate_post**](WebhooksApi.md#webhooks_by_webhookid_secret_rotate_post) | **POST** /webhooks/{webhookId}/secret/rotate | Rotate Webhook Signing Secret |
| [**webhooks_get**](WebhooksApi.md#webhooks_get) | **GET** /webhooks | List Webhooks |
| [**webhooks_post**](WebhooksApi.md#webhooks_post) | **POST** /webhooks | Add Webhook |


## webhooks_by_webhookid_delete

> <Api5Envelope> webhooks_by_webhookid_delete(webhook_id, opts)

Delete Webhook

Deletes a webhook. Notifications already queued for it may still be delivered. Required Access Level: ModifyWebNotifications

### Examples

```ruby
require 'time'
require 'ElasticEmail'
# setup authorization
ElasticEmail.configure do |config|
  # Configure API key authorization: apikey
  config.api_key['X-Auth-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Auth-Token'] = 'Bearer'
end

api_instance = ElasticEmail::WebhooksApi.new
webhook_id = 'webhook_id_example' # String | Identifier of the webhook (a UUID), as returned when it was added.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Delete Webhook
  result = api_instance.webhooks_by_webhookid_delete(webhook_id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_by_webhookid_delete: #{e}"
end
```

#### Using the webhooks_by_webhookid_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Api5Envelope>, Integer, Hash)> webhooks_by_webhookid_delete_with_http_info(webhook_id, opts)

```ruby
begin
  # Delete Webhook
  data, status_code, headers = api_instance.webhooks_by_webhookid_delete_with_http_info(webhook_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Api5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_by_webhookid_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | Identifier of the webhook (a UUID), as returned when it was added. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## webhooks_by_webhookid_get

> <WebhookDetailsApi5Envelope> webhooks_by_webhookid_get(webhook_id, opts)

Load Webhook

Returns a webhook, including whether anything stops it from being notified. Its signing secret is never included. Required Access Level: ViewWebNotifications

### Examples

```ruby
require 'time'
require 'ElasticEmail'
# setup authorization
ElasticEmail.configure do |config|
  # Configure API key authorization: apikey
  config.api_key['X-Auth-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Auth-Token'] = 'Bearer'
end

api_instance = ElasticEmail::WebhooksApi.new
webhook_id = 'webhook_id_example' # String | Identifier of the webhook (a UUID), as returned when it was added.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Load Webhook
  result = api_instance.webhooks_by_webhookid_get(webhook_id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_by_webhookid_get: #{e}"
end
```

#### Using the webhooks_by_webhookid_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhookDetailsApi5Envelope>, Integer, Hash)> webhooks_by_webhookid_get_with_http_info(webhook_id, opts)

```ruby
begin
  # Load Webhook
  data, status_code, headers = api_instance.webhooks_by_webhookid_get_with_http_info(webhook_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhookDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_by_webhookid_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | Identifier of the webhook (a UUID), as returned when it was added. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**WebhookDetailsApi5Envelope**](WebhookDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## webhooks_by_webhookid_patch

> <WebhookDetailsApi5Envelope> webhooks_by_webhookid_patch(webhook_id, webhook_changes, opts)

Update Webhook

Changes a webhook. Only the fields in the body change: a field left out, or sent as null, keeps its current value, while false is a value and turns the setting off, so send only what should change. Events change one at a time the same way. A URL other than the current one is sent a test notification first, sent and signed the way the webhook sends, and saved only if it answers with a 2xx status; a signed webhook's endpoint already has the secret, so 401 and 403 are refused here. The current URL sent back unchanged is not tested again, so a webhook whose endpoint fails can still be disabled with the object read from Load Webhook. Signing and the delivery method cannot be changed: add a new webhook under a different URL for that, then delete this one. Required Access Level: ModifyWebNotifications

### Examples

```ruby
require 'time'
require 'ElasticEmail'
# setup authorization
ElasticEmail.configure do |config|
  # Configure API key authorization: apikey
  config.api_key['X-Auth-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Auth-Token'] = 'Bearer'
end

api_instance = ElasticEmail::WebhooksApi.new
webhook_id = 'webhook_id_example' # String | Identifier of the webhook (a UUID), as returned when it was added.
webhook_changes = ElasticEmail::WebhookChanges.new # WebhookChanges | Values to change
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Update Webhook
  result = api_instance.webhooks_by_webhookid_patch(webhook_id, webhook_changes, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_by_webhookid_patch: #{e}"
end
```

#### Using the webhooks_by_webhookid_patch_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhookDetailsApi5Envelope>, Integer, Hash)> webhooks_by_webhookid_patch_with_http_info(webhook_id, webhook_changes, opts)

```ruby
begin
  # Update Webhook
  data, status_code, headers = api_instance.webhooks_by_webhookid_patch_with_http_info(webhook_id, webhook_changes, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhookDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_by_webhookid_patch_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | Identifier of the webhook (a UUID), as returned when it was added. |  |
| **webhook_changes** | [**WebhookChanges**](WebhookChanges.md) | Values to change |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**WebhookDetailsApi5Envelope**](WebhookDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## webhooks_by_webhookid_secret_rotate_post

> <WebhookDetailsApi5Envelope> webhooks_by_webhookid_secret_rotate_post(webhook_id, opts)

Rotate Webhook Signing Secret

Replaces the signing secret of a webhook added with signing, and returns the new secret in this response only. The previous secret is not kept, so update the endpoint promptly: a notification it rejects meanwhile is retried and signed with the new secret. Signatures are verified as Add Webhook describes. A webhook added without signing has no secret to rotate. Required Access Level: ModifyWebNotifications

### Examples

```ruby
require 'time'
require 'ElasticEmail'
# setup authorization
ElasticEmail.configure do |config|
  # Configure API key authorization: apikey
  config.api_key['X-Auth-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Auth-Token'] = 'Bearer'
end

api_instance = ElasticEmail::WebhooksApi.new
webhook_id = 'webhook_id_example' # String | Identifier of the webhook (a UUID), as returned when it was added.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Rotate Webhook Signing Secret
  result = api_instance.webhooks_by_webhookid_secret_rotate_post(webhook_id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_by_webhookid_secret_rotate_post: #{e}"
end
```

#### Using the webhooks_by_webhookid_secret_rotate_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhookDetailsApi5Envelope>, Integer, Hash)> webhooks_by_webhookid_secret_rotate_post_with_http_info(webhook_id, opts)

```ruby
begin
  # Rotate Webhook Signing Secret
  data, status_code, headers = api_instance.webhooks_by_webhookid_secret_rotate_post_with_http_info(webhook_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhookDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_by_webhookid_secret_rotate_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_id** | **String** | Identifier of the webhook (a UUID), as returned when it was added. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**WebhookDetailsApi5Envelope**](WebhookDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## webhooks_get

> <WebhookDetailsListApi5Envelope> webhooks_get(opts)

List Webhooks

Returns the account's webhooks. Signing secrets are never included. Required Access Level: ViewWebNotifications

### Examples

```ruby
require 'time'
require 'ElasticEmail'
# setup authorization
ElasticEmail.configure do |config|
  # Configure API key authorization: apikey
  config.api_key['X-Auth-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Auth-Token'] = 'Bearer'
end

api_instance = ElasticEmail::WebhooksApi.new
opts = {
  limit: 56, # Integer | How many webhooks to return.
  offset: 56, # Integer | How many webhooks to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Webhooks
  result = api_instance.webhooks_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_get: #{e}"
end
```

#### Using the webhooks_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhookDetailsListApi5Envelope>, Integer, Hash)> webhooks_get_with_http_info(opts)

```ruby
begin
  # List Webhooks
  data, status_code, headers = api_instance.webhooks_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhookDetailsListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** | How many webhooks to return. | [optional][default to 50] |
| **offset** | **Integer** | How many webhooks to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**WebhookDetailsListApi5Envelope**](WebhookDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## webhooks_post

> <WebhookDetailsApi5Envelope> webhooks_post(webhook_to_add, opts)

Add Webhook

Adds a webhook. Elastic Email first sends the URL a test notification with sample data, the way the webhook will send, and adds the webhook only if the endpoint answers with a 2xx status; for a signed webhook 401 and 403 are accepted too, because the endpoint cannot know the secret yet. A signed webhook's secret is returned in this response and never again. Signing and the delivery method cannot be changed later. Notifications: one request per event, with flat string fields, in the query string (Get) or as a JSON object body (PostJson, Content-Type application/json). Fields: transaction, to, from, date, status (the event's name as in Events: Sent, Opened, Clicked, Unsubscribed, AbuseReport or Error), channel, account, category, subject, messageid; target for a click; ip, country, state, city and useragent for opens and clicks when known; postback and the message's custom postback headers when set. In a JSON body, to, from, channel, subject and messageid may be null. Answer any notification with a 2xx status; anything else is retried with backoff for up to 24 hours. PostJson and signed webhooks do not follow redirects. Verifying a signed request: it carries X-ElasticEmail-Timestamp (Unix seconds), X-ElasticEmail-Webhook-Id and X-ElasticEmail-Signature, a comma-separated list of v1=<hex> entries. Read the raw body before parsing it. Join with line feeds the timestamp, the method (GET or POST), the request target (path and query exactly as received, still URL-encoded) and the raw body (empty for GET): \"{timestamp}\\n{METHOD}\\n{target}\\n{body}\". Compute HMAC-SHA256 over it, keyed with the UTF-8 bytes of the signing secret, as lowercase hex. Accept the request when any v1= entry matches in a constant-time comparison and the timestamp is within 5 minutes of your clock; otherwise answer 401, and the notification is retried. Every retry is signed again. Required Access Level: ModifyWebNotifications

### Examples

```ruby
require 'time'
require 'ElasticEmail'
# setup authorization
ElasticEmail.configure do |config|
  # Configure API key authorization: apikey
  config.api_key['X-Auth-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-Auth-Token'] = 'Bearer'
end

api_instance = ElasticEmail::WebhooksApi.new
webhook_to_add = ElasticEmail::WebhookToAdd.new({name: 'name_example', url: 'url_example'}) # WebhookToAdd | Webhook to add
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add Webhook
  result = api_instance.webhooks_post(webhook_to_add, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_post: #{e}"
end
```

#### Using the webhooks_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhookDetailsApi5Envelope>, Integer, Hash)> webhooks_post_with_http_info(webhook_to_add, opts)

```ruby
begin
  # Add Webhook
  data, status_code, headers = api_instance.webhooks_post_with_http_info(webhook_to_add, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhookDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_to_add** | [**WebhookToAdd**](WebhookToAdd.md) | Webhook to add |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**WebhookDetailsApi5Envelope**](WebhookDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

