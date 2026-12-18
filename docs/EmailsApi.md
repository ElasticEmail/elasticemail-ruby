# ElasticEmail::EmailsApi

All URIs are relative to *https://api.elasticemail.com/v5*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**emails_by_messageid_view_get**](EmailsApi.md#emails_by_messageid_view_get) | **GET** /emails/{messageId}/view | View Email |
| [**emails_by_transactionid_status_get**](EmailsApi.md#emails_by_transactionid_status_get) | **GET** /emails/{transactionId}/status | Get Send Status |
| [**emails_merge_file_post**](EmailsApi.md#emails_merge_file_post) | **POST** /emails/merge-file | Send Email To A CSV File |
| [**emails_post**](EmailsApi.md#emails_post) | **POST** /emails | Send Bulk Email |
| [**emails_transactional_post**](EmailsApi.md#emails_transactional_post) | **POST** /emails/transactional | Send Transactional Email |
| [**emails_transactional_with_attachments_post**](EmailsApi.md#emails_transactional_with_attachments_post) | **POST** /emails/transactional/with-attachments | Send Transactional Email With Attachments |
| [**emails_with_attachments_post**](EmailsApi.md#emails_with_attachments_post) | **POST** /emails/with-attachments | Send Bulk Email With Attachments |


## emails_by_messageid_view_get

> <EmailMessageApi5Envelope> emails_by_messageid_view_get(message_id, opts)

View Email

Returns one sent email: its content, the files it carried and what happened to it. The content of older emails is no longer kept. Required Access Level: ViewReports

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

api_instance = ElasticEmail::EmailsApi.new
message_id = 'message_id_example' # String | The email's message id, as a single-recipient send or the status operation returns it.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # View Email
  result = api_instance.emails_by_messageid_view_get(message_id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling EmailsApi->emails_by_messageid_view_get: #{e}"
end
```

#### Using the emails_by_messageid_view_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EmailMessageApi5Envelope>, Integer, Hash)> emails_by_messageid_view_get_with_http_info(message_id, opts)

```ruby
begin
  # View Email
  data, status_code, headers = api_instance.emails_by_messageid_view_get_with_http_info(message_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EmailMessageApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling EmailsApi->emails_by_messageid_view_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message_id** | **String** | The email&#39;s message id, as a single-recipient send or the status operation returns it. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EmailMessageApi5Envelope**](EmailMessageApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## emails_by_transactionid_status_get

> <EmailTransactionStatusApi5Envelope> emails_by_transactionid_status_get(transaction_id, opts)

Get Send Status

Says what has happened to a send: how far it has got, how many emails were delivered, and which recipients were not delivered and why. While the send is still going, the response's poll says when to ask again. Required Access Level: ViewReports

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

api_instance = ElasticEmail::EmailsApi.new
transaction_id = 'transaction_id_example' # String | The TransactionId the send returned.
opts = {
  include_recipients: true, # Boolean | Whether to list the addresses behind each count.
  include_message_ids: true, # Boolean | Whether to list the message id of every email in the send.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Get Send Status
  result = api_instance.emails_by_transactionid_status_get(transaction_id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling EmailsApi->emails_by_transactionid_status_get: #{e}"
end
```

#### Using the emails_by_transactionid_status_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EmailTransactionStatusApi5Envelope>, Integer, Hash)> emails_by_transactionid_status_get_with_http_info(transaction_id, opts)

```ruby
begin
  # Get Send Status
  data, status_code, headers = api_instance.emails_by_transactionid_status_get_with_http_info(transaction_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EmailTransactionStatusApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling EmailsApi->emails_by_transactionid_status_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **transaction_id** | **String** | The TransactionId the send returned. |  |
| **include_recipients** | **Boolean** | Whether to list the addresses behind each count. | [optional][default to false] |
| **include_message_ids** | **Boolean** | Whether to list the message id of every email in the send. | [optional][default to false] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EmailTransactionStatusApi5Envelope**](EmailTransactionStatusApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## emails_merge_file_post

> <EmailSendResultApi5Envelope> emails_merge_file_post(message, files, opts)

Send Email To A CSV File

Sends the email separately to each recipient listed in a CSV file sent with the request, each copy merged with the fields of the recipient's row. The CSV is the 'files' part whose file name the message gives as MergeFileName; any other files are attached. The response says the send was accepted; follow its poll to learn whether it was delivered. Send the request as multipart/form-data, not JSON: first a 'message' part holding the JSON metadata, then one 'files' part per file, carrying the file's raw bytes rather than base64. Required Access Level: SendHttp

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

api_instance = ElasticEmail::EmailsApi.new
message = ElasticEmail::MergeFileEmail.new({merge_file_name: 'merge_file_name_example', content: ElasticEmail::EmailContent.new}) # MergeFileEmail | 
files = [File.new('/path/to/some/file')] # Array<File> | The CSV of recipients, then any files to attach, one part per file, each with a file name.
opts = {
  idempotency_key: '6f1c2a7e-3b4d-4e8f-9a1b-2c3d4e5f6a7b', # String | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Send Email To A CSV File
  result = api_instance.emails_merge_file_post(message, files, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling EmailsApi->emails_merge_file_post: #{e}"
end
```

#### Using the emails_merge_file_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EmailSendResultApi5Envelope>, Integer, Hash)> emails_merge_file_post_with_http_info(message, files, opts)

```ruby
begin
  # Send Email To A CSV File
  data, status_code, headers = api_instance.emails_merge_file_post_with_http_info(message, files, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EmailSendResultApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling EmailsApi->emails_merge_file_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message** | [**MergeFileEmail**](MergeFileEmail.md) |  |  |
| **files** | **Array&lt;File&gt;** | The CSV of recipients, then any files to attach, one part per file, each with a file name. |  |
| **idempotency_key** | **String** | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request. | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EmailSendResultApi5Envelope**](EmailSendResultApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json, application/problem+json


## emails_post

> <EmailSendResultApi5Envelope> emails_post(bulk_email, opts)

Send Bulk Email

Sends the email separately to each recipient, each copy merged with that recipient's fields. The response says the send was accepted; follow its poll to learn whether it was delivered. To attach files sent with the request, use /emails/with-attachments, which takes the same message as multipart/form-data. Required Access Level: SendHttp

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

api_instance = ElasticEmail::EmailsApi.new
bulk_email = ElasticEmail::BulkEmail.new({recipients: [ElasticEmail::BulkEmailRecipient.new({email: 'email_example'})], content: ElasticEmail::EmailContent.new}) # BulkEmail | The email to send.
opts = {
  idempotency_key: '6f1c2a7e-3b4d-4e8f-9a1b-2c3d4e5f6a7b', # String | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Send Bulk Email
  result = api_instance.emails_post(bulk_email, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling EmailsApi->emails_post: #{e}"
end
```

#### Using the emails_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EmailSendResultApi5Envelope>, Integer, Hash)> emails_post_with_http_info(bulk_email, opts)

```ruby
begin
  # Send Bulk Email
  data, status_code, headers = api_instance.emails_post_with_http_info(bulk_email, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EmailSendResultApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling EmailsApi->emails_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **bulk_email** | [**BulkEmail**](BulkEmail.md) | The email to send. |  |
| **idempotency_key** | **String** | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request. | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EmailSendResultApi5Envelope**](EmailSendResultApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## emails_transactional_post

> <EmailSendResultApi5Envelope> emails_transactional_post(transactional_email, opts)

Send Transactional Email

Sends one email to a few recipients who all see one another. The response says the send was accepted; follow its poll to learn whether it was delivered. To attach files sent with the request, use the operation at /emails/transactional/with-attachments, which takes the same message as multipart/form-data. Required Access Level: SendHttp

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

api_instance = ElasticEmail::EmailsApi.new
transactional_email = ElasticEmail::TransactionalEmail.new({recipients: ElasticEmail::TransactionalEmailRecipients.new({to: ['to_example']}), content: ElasticEmail::EmailContent.new}) # TransactionalEmail | The email to send.
opts = {
  idempotency_key: '6f1c2a7e-3b4d-4e8f-9a1b-2c3d4e5f6a7b', # String | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Send Transactional Email
  result = api_instance.emails_transactional_post(transactional_email, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling EmailsApi->emails_transactional_post: #{e}"
end
```

#### Using the emails_transactional_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EmailSendResultApi5Envelope>, Integer, Hash)> emails_transactional_post_with_http_info(transactional_email, opts)

```ruby
begin
  # Send Transactional Email
  data, status_code, headers = api_instance.emails_transactional_post_with_http_info(transactional_email, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EmailSendResultApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling EmailsApi->emails_transactional_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **transactional_email** | [**TransactionalEmail**](TransactionalEmail.md) | The email to send. |  |
| **idempotency_key** | **String** | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request. | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EmailSendResultApi5Envelope**](EmailSendResultApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## emails_transactional_with_attachments_post

> <EmailSendResultApi5Envelope> emails_transactional_with_attachments_post(message, attachments, opts)

Send Transactional Email With Attachments

Sends one email to a few recipients who all see one another, with files attached. The response says the send was accepted; follow its poll to learn whether it was delivered. Without files to send, use /emails/transactional, which takes the same message as JSON. Send the request as multipart/form-data, not JSON: first a 'message' part holding the JSON metadata, then one 'attachments' part per file, carrying the file's raw bytes rather than base64. Required Access Level: SendHttp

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

api_instance = ElasticEmail::EmailsApi.new
message = ElasticEmail::TransactionalEmail.new({recipients: ElasticEmail::TransactionalEmailRecipients.new({to: ['to_example']}), content: ElasticEmail::EmailContent.new}) # TransactionalEmail | 
attachments = [File.new('/path/to/some/file')] # Array<File> | The files to attach, one part per file, each with a file name.
opts = {
  idempotency_key: '6f1c2a7e-3b4d-4e8f-9a1b-2c3d4e5f6a7b', # String | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Send Transactional Email With Attachments
  result = api_instance.emails_transactional_with_attachments_post(message, attachments, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling EmailsApi->emails_transactional_with_attachments_post: #{e}"
end
```

#### Using the emails_transactional_with_attachments_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EmailSendResultApi5Envelope>, Integer, Hash)> emails_transactional_with_attachments_post_with_http_info(message, attachments, opts)

```ruby
begin
  # Send Transactional Email With Attachments
  data, status_code, headers = api_instance.emails_transactional_with_attachments_post_with_http_info(message, attachments, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EmailSendResultApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling EmailsApi->emails_transactional_with_attachments_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message** | [**TransactionalEmail**](TransactionalEmail.md) |  |  |
| **attachments** | **Array&lt;File&gt;** | The files to attach, one part per file, each with a file name. |  |
| **idempotency_key** | **String** | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request. | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EmailSendResultApi5Envelope**](EmailSendResultApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json, application/problem+json


## emails_with_attachments_post

> <EmailSendResultApi5Envelope> emails_with_attachments_post(message, attachments, opts)

Send Bulk Email With Attachments

Sends the email separately to each recipient, each copy merged with that recipient's fields, with files attached. The response says the send was accepted; follow its poll to learn whether it was delivered. Without files to send, use /emails, which takes the same message as JSON. Send the request as multipart/form-data, not JSON: first a 'message' part holding the JSON metadata, then one 'attachments' part per file, carrying the file's raw bytes rather than base64. Required Access Level: SendHttp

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

api_instance = ElasticEmail::EmailsApi.new
message = ElasticEmail::BulkEmail.new({recipients: [ElasticEmail::BulkEmailRecipient.new({email: 'email_example'})], content: ElasticEmail::EmailContent.new}) # BulkEmail | 
attachments = [File.new('/path/to/some/file')] # Array<File> | The files to attach, one part per file, each with a file name.
opts = {
  idempotency_key: '6f1c2a7e-3b4d-4e8f-9a1b-2c3d4e5f6a7b', # String | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Send Bulk Email With Attachments
  result = api_instance.emails_with_attachments_post(message, attachments, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling EmailsApi->emails_with_attachments_post: #{e}"
end
```

#### Using the emails_with_attachments_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EmailSendResultApi5Envelope>, Integer, Hash)> emails_with_attachments_post_with_http_info(message, attachments, opts)

```ruby
begin
  # Send Bulk Email With Attachments
  data, status_code, headers = api_instance.emails_with_attachments_post_with_http_info(message, attachments, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EmailSendResultApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling EmailsApi->emails_with_attachments_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message** | [**BulkEmail**](BulkEmail.md) |  |  |
| **attachments** | **Array&lt;File&gt;** | The files to attach, one part per file, each with a file name. |  |
| **idempotency_key** | **String** | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request. | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EmailSendResultApi5Envelope**](EmailSendResultApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json, application/problem+json

