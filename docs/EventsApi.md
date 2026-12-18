# ElasticEmail::EventsApi

All URIs are relative to *https://api.elasticemail.com/v5*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**events_by_transactionid_get**](EventsApi.md#events_by_transactionid_get) | **GET** /events/{transactionId} | List Transaction Events |
| [**events_channels_by_name_export_post**](EventsApi.md#events_channels_by_name_export_post) | **POST** /events/channels/{name}/export | Export Channel Events |
| [**events_channels_by_name_get**](EventsApi.md#events_channels_by_name_get) | **GET** /events/channels/{name} | List Channel Events |
| [**events_channels_export_by_id_status_get**](EventsApi.md#events_channels_export_by_id_status_get) | **GET** /events/channels/export/{id}/status | Get Channel Event Export Status |
| [**events_export_by_id_status_get**](EventsApi.md#events_export_by_id_status_get) | **GET** /events/export/{id}/status | Get Event Export Status |
| [**events_export_post**](EventsApi.md#events_export_post) | **POST** /events/export | Export Events |
| [**events_get**](EventsApi.md#events_get) | **GET** /events | List Events |
| [**events_messages_by_msgid_get**](EventsApi.md#events_messages_by_msgid_get) | **GET** /events/messages/{msgid} | Load Message Event History |


## events_by_transactionid_get

> <EventDetailsListApi5Envelope> events_by_transactionid_get(transaction_id, opts)

List Transaction Events

Returns a page of delivery and engagement events for one transaction. Follow the page.next operation when page.has_more is true. Required Access Level: ViewReports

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

api_instance = ElasticEmail::EventsApi.new
transaction_id = 'transaction_id_example' # String | Transaction identifier returned when the email was sent.
opts = {
  from: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range.
  to: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range.
  order_by: ElasticEmail::EventOrderBy::DATE_DESCENDING, # EventOrderBy | Ordering for event timestamps.
  limit: 56, # Integer | How many events to return.
  offset: 56, # Integer | How many matching events to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Transaction Events
  result = api_instance.events_by_transactionid_get(transaction_id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_by_transactionid_get: #{e}"
end
```

#### Using the events_by_transactionid_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EventDetailsListApi5Envelope>, Integer, Hash)> events_by_transactionid_get_with_http_info(transaction_id, opts)

```ruby
begin
  # List Transaction Events
  data, status_code, headers = api_instance.events_by_transactionid_get_with_http_info(transaction_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EventDetailsListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_by_transactionid_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **transaction_id** | **String** | Transaction identifier returned when the email was sent. |  |
| **from** | **Time** | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range. | [optional] |
| **to** | **Time** | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range. | [optional] |
| **order_by** | [**EventOrderBy**](.md) | Ordering for event timestamps. | [optional] |
| **limit** | **Integer** | How many events to return. | [optional][default to 50] |
| **offset** | **Integer** | How many matching events to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EventDetailsListApi5Envelope**](EventDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## events_channels_by_name_export_post

> <EventExportApi5Envelope> events_channels_by_name_export_post(name, opts)

Export Channel Events

Starts an asynchronous export of delivery and engagement events for one channel. Poll the returned status operation until the export is Ready. Required Access Level: Export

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

api_instance = ElasticEmail::EventsApi.new
name = 'name_example' # String | Name of the channel whose events are exported.
opts = {
  event_types: [ElasticEmail::EventType::SUBMISSION], # Array<EventType> | Event types to include. Omit to include every public event type.
  from: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range.
  to: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range.
  file_format: ElasticEmail::EventExportFileFormat::CSV, # EventExportFileFormat | Format of the generated export file.
  compression_format: ElasticEmail::EventExportCompressionFormat::NONE, # EventExportCompressionFormat | Compression applied to the generated export file.
  file_name: 'file_name_example', # String | Optional name for the generated export file.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Export Channel Events
  result = api_instance.events_channels_by_name_export_post(name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_channels_by_name_export_post: #{e}"
end
```

#### Using the events_channels_by_name_export_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EventExportApi5Envelope>, Integer, Hash)> events_channels_by_name_export_post_with_http_info(name, opts)

```ruby
begin
  # Export Channel Events
  data, status_code, headers = api_instance.events_channels_by_name_export_post_with_http_info(name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EventExportApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_channels_by_name_export_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | Name of the channel whose events are exported. |  |
| **event_types** | [**Array&lt;EventType&gt;**](EventType.md) | Event types to include. Omit to include every public event type. | [optional] |
| **from** | **Time** | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range. | [optional] |
| **to** | **Time** | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range. | [optional] |
| **file_format** | [**EventExportFileFormat**](.md) | Format of the generated export file. | [optional] |
| **compression_format** | [**EventExportCompressionFormat**](.md) | Compression applied to the generated export file. | [optional] |
| **file_name** | **String** | Optional name for the generated export file. | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EventExportApi5Envelope**](EventExportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## events_channels_by_name_get

> <EventDetailsListApi5Envelope> events_channels_by_name_get(name, opts)

List Channel Events

Returns a page of delivery and engagement events for one channel. Follow the page.next operation when page.has_more is true. Required Access Level: ViewReports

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

api_instance = ElasticEmail::EventsApi.new
name = 'name_example' # String | Name of the channel whose events are returned.
opts = {
  event_types: [ElasticEmail::EventType::SUBMISSION], # Array<EventType> | Event types to include. Omit to include every public event type.
  from: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range.
  to: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range.
  order_by: ElasticEmail::EventOrderBy::DATE_DESCENDING, # EventOrderBy | Ordering for event timestamps.
  limit: 56, # Integer | How many events to return.
  offset: 56, # Integer | How many matching events to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Channel Events
  result = api_instance.events_channels_by_name_get(name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_channels_by_name_get: #{e}"
end
```

#### Using the events_channels_by_name_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EventDetailsListApi5Envelope>, Integer, Hash)> events_channels_by_name_get_with_http_info(name, opts)

```ruby
begin
  # List Channel Events
  data, status_code, headers = api_instance.events_channels_by_name_get_with_http_info(name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EventDetailsListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_channels_by_name_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | Name of the channel whose events are returned. |  |
| **event_types** | [**Array&lt;EventType&gt;**](EventType.md) | Event types to include. Omit to include every public event type. | [optional] |
| **from** | **Time** | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range. | [optional] |
| **to** | **Time** | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range. | [optional] |
| **order_by** | [**EventOrderBy**](.md) | Ordering for event timestamps. | [optional] |
| **limit** | **Integer** | How many events to return. | [optional][default to 50] |
| **offset** | **Integer** | How many matching events to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EventDetailsListApi5Envelope**](EventDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## events_channels_export_by_id_status_get

> <EventExportStatusApi5Envelope> events_channels_export_by_id_status_get(id, opts)

Get Channel Event Export Status

Returns the current status of a channel event export. Required Access Level: Export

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

api_instance = ElasticEmail::EventsApi.new
id = '38400000-8cf0-11bd-b23e-10b96e4ef00d' # String | Export identifier returned when the export was started.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Get Channel Event Export Status
  result = api_instance.events_channels_export_by_id_status_get(id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_channels_export_by_id_status_get: #{e}"
end
```

#### Using the events_channels_export_by_id_status_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EventExportStatusApi5Envelope>, Integer, Hash)> events_channels_export_by_id_status_get_with_http_info(id, opts)

```ruby
begin
  # Get Channel Event Export Status
  data, status_code, headers = api_instance.events_channels_export_by_id_status_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EventExportStatusApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_channels_export_by_id_status_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Export identifier returned when the export was started. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EventExportStatusApi5Envelope**](EventExportStatusApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## events_export_by_id_status_get

> <EventExportStatusApi5Envelope> events_export_by_id_status_get(id, opts)

Get Event Export Status

Returns the current status of an account event export. Required Access Level: Export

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

api_instance = ElasticEmail::EventsApi.new
id = '38400000-8cf0-11bd-b23e-10b96e4ef00d' # String | Export identifier returned when the export was started.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Get Event Export Status
  result = api_instance.events_export_by_id_status_get(id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_export_by_id_status_get: #{e}"
end
```

#### Using the events_export_by_id_status_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EventExportStatusApi5Envelope>, Integer, Hash)> events_export_by_id_status_get_with_http_info(id, opts)

```ruby
begin
  # Get Event Export Status
  data, status_code, headers = api_instance.events_export_by_id_status_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EventExportStatusApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_export_by_id_status_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Export identifier returned when the export was started. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EventExportStatusApi5Envelope**](EventExportStatusApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## events_export_post

> <EventExportApi5Envelope> events_export_post(opts)

Export Events

Starts an asynchronous export of account delivery and engagement events. Poll the returned status operation until the export is Ready. Required Access Level: Export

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

api_instance = ElasticEmail::EventsApi.new
opts = {
  event_types: [ElasticEmail::EventType::SUBMISSION], # Array<EventType> | Event types to include. Omit to include every public event type.
  from: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range.
  to: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range.
  file_format: ElasticEmail::EventExportFileFormat::CSV, # EventExportFileFormat | Format of the generated export file.
  compression_format: ElasticEmail::EventExportCompressionFormat::NONE, # EventExportCompressionFormat | Compression applied to the generated export file.
  file_name: 'file_name_example', # String | Optional name for the generated export file.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Export Events
  result = api_instance.events_export_post(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_export_post: #{e}"
end
```

#### Using the events_export_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EventExportApi5Envelope>, Integer, Hash)> events_export_post_with_http_info(opts)

```ruby
begin
  # Export Events
  data, status_code, headers = api_instance.events_export_post_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EventExportApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_export_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **event_types** | [**Array&lt;EventType&gt;**](EventType.md) | Event types to include. Omit to include every public event type. | [optional] |
| **from** | **Time** | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range. | [optional] |
| **to** | **Time** | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range. | [optional] |
| **file_format** | [**EventExportFileFormat**](.md) | Format of the generated export file. | [optional] |
| **compression_format** | [**EventExportCompressionFormat**](.md) | Compression applied to the generated export file. | [optional] |
| **file_name** | **String** | Optional name for the generated export file. | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EventExportApi5Envelope**](EventExportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## events_get

> <EventDetailsListApi5Envelope> events_get(opts)

List Events

Returns a page of delivery and engagement events for the account. Follow the page.next operation when page.has_more is true. Required Access Level: ViewReports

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

api_instance = ElasticEmail::EventsApi.new
opts = {
  event_types: [ElasticEmail::EventType::SUBMISSION], # Array<EventType> | Event types to include. Omit to include every public event type.
  from: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range.
  to: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range.
  order_by: ElasticEmail::EventOrderBy::DATE_DESCENDING, # EventOrderBy | Ordering for event timestamps.
  limit: 56, # Integer | How many events to return.
  offset: 56, # Integer | How many matching events to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Events
  result = api_instance.events_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_get: #{e}"
end
```

#### Using the events_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EventDetailsListApi5Envelope>, Integer, Hash)> events_get_with_http_info(opts)

```ruby
begin
  # List Events
  data, status_code, headers = api_instance.events_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EventDetailsListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **event_types** | [**Array&lt;EventType&gt;**](EventType.md) | Event types to include. Omit to include every public event type. | [optional] |
| **from** | **Time** | Inclusive RFC 3339 UTC timestamp ending in Z at which to start the range. | [optional] |
| **to** | **Time** | Inclusive RFC 3339 UTC timestamp ending in Z at which to end the range. | [optional] |
| **order_by** | [**EventOrderBy**](.md) | Ordering for event timestamps. | [optional] |
| **limit** | **Integer** | How many events to return. | [optional][default to 50] |
| **offset** | **Integer** | How many matching events to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EventDetailsListApi5Envelope**](EventDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## events_messages_by_msgid_get

> <MessageEventHistoryApi5Envelope> events_messages_by_msgid_get(msgid, opts)

Load Message Event History

Returns the complete retained event history for one message ID. When the retained partition exists but no event has arrived yet, the response is Pending and its poll tells the caller how to wait. A false EventHorizon.HistoryComplete means delivery is still pending or the message's log partition has expired; inspect EventHorizon.Detail to distinguish them. Required Access Level: ViewReports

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

api_instance = ElasticEmail::EventsApi.new
msgid = 'msgid_example' # String | Message identifier returned when the email was sent.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Load Message Event History
  result = api_instance.events_messages_by_msgid_get(msgid, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_messages_by_msgid_get: #{e}"
end
```

#### Using the events_messages_by_msgid_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<MessageEventHistoryApi5Envelope>, Integer, Hash)> events_messages_by_msgid_get_with_http_info(msgid, opts)

```ruby
begin
  # Load Message Event History
  data, status_code, headers = api_instance.events_messages_by_msgid_get_with_http_info(msgid, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <MessageEventHistoryApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling EventsApi->events_messages_by_msgid_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **msgid** | **String** | Message identifier returned when the email was sent. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**MessageEventHistoryApi5Envelope**](MessageEventHistoryApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

