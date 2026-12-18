# ElasticEmail::SuppressionsApi

All URIs are relative to *https://api.elasticemail.com/v5*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**suppressions_bounces_get**](SuppressionsApi.md#suppressions_bounces_get) | **GET** /suppressions/bounces | List Bounced Suppressions |
| [**suppressions_bounces_import_post**](SuppressionsApi.md#suppressions_bounces_import_post) | **POST** /suppressions/bounces/import | Import Bounced Suppressions |
| [**suppressions_bounces_post**](SuppressionsApi.md#suppressions_bounces_post) | **POST** /suppressions/bounces | Add Bounced Suppressions |
| [**suppressions_by_email_delete**](SuppressionsApi.md#suppressions_by_email_delete) | **DELETE** /suppressions/{email} | Delete Suppression |
| [**suppressions_by_email_get**](SuppressionsApi.md#suppressions_by_email_get) | **GET** /suppressions/{email} | Get Suppression |
| [**suppressions_complaints_get**](SuppressionsApi.md#suppressions_complaints_get) | **GET** /suppressions/complaints | List Complaint Suppressions |
| [**suppressions_complaints_import_post**](SuppressionsApi.md#suppressions_complaints_import_post) | **POST** /suppressions/complaints/import | Import Complaint Suppressions |
| [**suppressions_complaints_post**](SuppressionsApi.md#suppressions_complaints_post) | **POST** /suppressions/complaints | Add Complaint Suppressions |
| [**suppressions_get**](SuppressionsApi.md#suppressions_get) | **GET** /suppressions | List Suppressions |
| [**suppressions_post**](SuppressionsApi.md#suppressions_post) | **POST** /suppressions | Add Suppressions |
| [**suppressions_unsubscribes_get**](SuppressionsApi.md#suppressions_unsubscribes_get) | **GET** /suppressions/unsubscribes | List Unsubscribed Suppressions |
| [**suppressions_unsubscribes_import_post**](SuppressionsApi.md#suppressions_unsubscribes_import_post) | **POST** /suppressions/unsubscribes/import | Import Unsubscribed Suppressions |
| [**suppressions_unsubscribes_post**](SuppressionsApi.md#suppressions_unsubscribes_post) | **POST** /suppressions/unsubscribes | Add Unsubscribed Suppressions |


## suppressions_bounces_get

> <SuppressionListApi5Envelope> suppressions_bounces_get(opts)

List Bounced Suppressions

Returns recipients whose delivery permanently bounced. Required Access Level: ViewContacts, ViewSuppressions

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

api_instance = ElasticEmail::SuppressionsApi.new
opts = {
  search: 'search_example', # String | Optional text in the recipient address.
  limit: 56, # Integer | How many suppressions to return.
  offset: 56, # Integer | How many suppressions to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Bounced Suppressions
  result = api_instance.suppressions_bounces_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_bounces_get: #{e}"
end
```

#### Using the suppressions_bounces_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SuppressionListApi5Envelope>, Integer, Hash)> suppressions_bounces_get_with_http_info(opts)

```ruby
begin
  # List Bounced Suppressions
  data, status_code, headers = api_instance.suppressions_bounces_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SuppressionListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_bounces_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **search** | **String** | Optional text in the recipient address. | [optional] |
| **limit** | **Integer** | How many suppressions to return. | [optional][default to 50] |
| **offset** | **Integer** | How many suppressions to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SuppressionListApi5Envelope**](SuppressionListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## suppressions_bounces_import_post

> <SuppressionImportApi5Envelope> suppressions_bounces_import_post(body, opts)

Import Bounced Suppressions

Imports a file of recipients whose delivery permanently bounced. Send the file as the raw request body. Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. Required Access Level: ModifyContacts, ModifySuppressions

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

api_instance = ElasticEmail::SuppressionsApi.new
body = File.new('/path/to/some/file') # File | Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. File to import, sent as the whole body.
opts = {
  content_disposition: 'content_disposition_example', # String | The file's name, as attachment; filename=\"name.ext\" (or filename*= for a non-ASCII name).
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Import Bounced Suppressions
  result = api_instance.suppressions_bounces_import_post(body, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_bounces_import_post: #{e}"
end
```

#### Using the suppressions_bounces_import_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SuppressionImportApi5Envelope>, Integer, Hash)> suppressions_bounces_import_post_with_http_info(body, opts)

```ruby
begin
  # Import Bounced Suppressions
  data, status_code, headers = api_instance.suppressions_bounces_import_post_with_http_info(body, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SuppressionImportApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_bounces_import_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **body** | **File** | Send the file&#39;s raw bytes as the whole body, not JSON or multipart, with the file&#39;s own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation&#39;s other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. File to import, sent as the whole body. |  |
| **content_disposition** | **String** | The file&#39;s name, as attachment; filename&#x3D;\&quot;name.ext\&quot; (or filename*&#x3D; for a non-ASCII name). | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SuppressionImportApi5Envelope**](SuppressionImportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/octet-stream
- **Accept**: application/json, application/problem+json


## suppressions_bounces_post

> <SuppressionsAddedApi5Envelope> suppressions_bounces_post(emails_to_suppress, opts)

Add Bounced Suppressions

Suppresses up to 1,000 recipients whose delivery permanently bounced. Required Access Level: ModifyContacts, ModifySuppressions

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

api_instance = ElasticEmail::SuppressionsApi.new
emails_to_suppress = ElasticEmail::EmailsToSuppress.new({emails: ['emails_example']}) # EmailsToSuppress | Addresses to suppress.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add Bounced Suppressions
  result = api_instance.suppressions_bounces_post(emails_to_suppress, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_bounces_post: #{e}"
end
```

#### Using the suppressions_bounces_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SuppressionsAddedApi5Envelope>, Integer, Hash)> suppressions_bounces_post_with_http_info(emails_to_suppress, opts)

```ruby
begin
  # Add Bounced Suppressions
  data, status_code, headers = api_instance.suppressions_bounces_post_with_http_info(emails_to_suppress, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SuppressionsAddedApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_bounces_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **emails_to_suppress** | [**EmailsToSuppress**](EmailsToSuppress.md) | Addresses to suppress. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SuppressionsAddedApi5Envelope**](SuppressionsAddedApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## suppressions_by_email_delete

> <SuppressionApi5Envelope> suppressions_by_email_delete(email, opts)

Delete Suppression

Removes one suppressed recipient after the caller confirms a person has approved removal for its particular reason. Required Access Level: ModifyContacts, ModifySuppressions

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

api_instance = ElasticEmail::SuppressionsApi.new
email = 'email_example' # String | Suppressed email address to remove.
opts = {
  human_approved: true, # Boolean | Set to true only after a person has approved removal after inspecting the suppression. This confirmation is not independently verifiable by the API.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Delete Suppression
  result = api_instance.suppressions_by_email_delete(email, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_by_email_delete: #{e}"
end
```

#### Using the suppressions_by_email_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SuppressionApi5Envelope>, Integer, Hash)> suppressions_by_email_delete_with_http_info(email, opts)

```ruby
begin
  # Delete Suppression
  data, status_code, headers = api_instance.suppressions_by_email_delete_with_http_info(email, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SuppressionApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_by_email_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | Suppressed email address to remove. |  |
| **human_approved** | **Boolean** | Set to true only after a person has approved removal after inspecting the suppression. This confirmation is not independently verifiable by the API. | [optional][default to false] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SuppressionApi5Envelope**](SuppressionApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## suppressions_by_email_get

> <SuppressionApi5Envelope> suppressions_by_email_get(email, opts)

Get Suppression

Returns why one recipient is suppressed and whether a person may decide to remove it. Required Access Level: ViewContacts, ViewSuppressions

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

api_instance = ElasticEmail::SuppressionsApi.new
email = 'email_example' # String | Suppressed email address.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Get Suppression
  result = api_instance.suppressions_by_email_get(email, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_by_email_get: #{e}"
end
```

#### Using the suppressions_by_email_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SuppressionApi5Envelope>, Integer, Hash)> suppressions_by_email_get_with_http_info(email, opts)

```ruby
begin
  # Get Suppression
  data, status_code, headers = api_instance.suppressions_by_email_get_with_http_info(email, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SuppressionApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_by_email_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | Suppressed email address. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SuppressionApi5Envelope**](SuppressionApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## suppressions_complaints_get

> <SuppressionListApi5Envelope> suppressions_complaints_get(opts)

List Complaint Suppressions

Returns recipients who reported email as spam or abuse. Required Access Level: ViewContacts, ViewSuppressions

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

api_instance = ElasticEmail::SuppressionsApi.new
opts = {
  search: 'search_example', # String | Optional text in the recipient address.
  limit: 56, # Integer | How many suppressions to return.
  offset: 56, # Integer | How many suppressions to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Complaint Suppressions
  result = api_instance.suppressions_complaints_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_complaints_get: #{e}"
end
```

#### Using the suppressions_complaints_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SuppressionListApi5Envelope>, Integer, Hash)> suppressions_complaints_get_with_http_info(opts)

```ruby
begin
  # List Complaint Suppressions
  data, status_code, headers = api_instance.suppressions_complaints_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SuppressionListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_complaints_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **search** | **String** | Optional text in the recipient address. | [optional] |
| **limit** | **Integer** | How many suppressions to return. | [optional][default to 50] |
| **offset** | **Integer** | How many suppressions to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SuppressionListApi5Envelope**](SuppressionListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## suppressions_complaints_import_post

> <SuppressionImportApi5Envelope> suppressions_complaints_import_post(body, opts)

Import Complaint Suppressions

Imports a file of recipients who reported email as spam or abuse. Send the file as the raw request body. Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. Required Access Level: ModifyContacts, ModifySuppressions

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

api_instance = ElasticEmail::SuppressionsApi.new
body = File.new('/path/to/some/file') # File | Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. File to import, sent as the whole body.
opts = {
  content_disposition: 'content_disposition_example', # String | The file's name, as attachment; filename=\"name.ext\" (or filename*= for a non-ASCII name).
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Import Complaint Suppressions
  result = api_instance.suppressions_complaints_import_post(body, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_complaints_import_post: #{e}"
end
```

#### Using the suppressions_complaints_import_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SuppressionImportApi5Envelope>, Integer, Hash)> suppressions_complaints_import_post_with_http_info(body, opts)

```ruby
begin
  # Import Complaint Suppressions
  data, status_code, headers = api_instance.suppressions_complaints_import_post_with_http_info(body, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SuppressionImportApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_complaints_import_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **body** | **File** | Send the file&#39;s raw bytes as the whole body, not JSON or multipart, with the file&#39;s own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation&#39;s other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. File to import, sent as the whole body. |  |
| **content_disposition** | **String** | The file&#39;s name, as attachment; filename&#x3D;\&quot;name.ext\&quot; (or filename*&#x3D; for a non-ASCII name). | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SuppressionImportApi5Envelope**](SuppressionImportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/octet-stream
- **Accept**: application/json, application/problem+json


## suppressions_complaints_post

> <SuppressionsAddedApi5Envelope> suppressions_complaints_post(emails_to_suppress, opts)

Add Complaint Suppressions

Suppresses up to 1,000 recipients who reported email as spam or abuse. Required Access Level: ModifyContacts, ModifySuppressions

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

api_instance = ElasticEmail::SuppressionsApi.new
emails_to_suppress = ElasticEmail::EmailsToSuppress.new({emails: ['emails_example']}) # EmailsToSuppress | Addresses to suppress.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add Complaint Suppressions
  result = api_instance.suppressions_complaints_post(emails_to_suppress, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_complaints_post: #{e}"
end
```

#### Using the suppressions_complaints_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SuppressionsAddedApi5Envelope>, Integer, Hash)> suppressions_complaints_post_with_http_info(emails_to_suppress, opts)

```ruby
begin
  # Add Complaint Suppressions
  data, status_code, headers = api_instance.suppressions_complaints_post_with_http_info(emails_to_suppress, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SuppressionsAddedApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_complaints_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **emails_to_suppress** | [**EmailsToSuppress**](EmailsToSuppress.md) | Addresses to suppress. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SuppressionsAddedApi5Envelope**](SuppressionsAddedApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## suppressions_get

> <SuppressionListApi5Envelope> suppressions_get(opts)

List Suppressions

Returns suppressed recipients on the account, regardless of their suppression reason. Required Access Level: ViewContacts, ViewSuppressions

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

api_instance = ElasticEmail::SuppressionsApi.new
opts = {
  limit: 56, # Integer | How many suppressions to return.
  offset: 56, # Integer | How many suppressions to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Suppressions
  result = api_instance.suppressions_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_get: #{e}"
end
```

#### Using the suppressions_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SuppressionListApi5Envelope>, Integer, Hash)> suppressions_get_with_http_info(opts)

```ruby
begin
  # List Suppressions
  data, status_code, headers = api_instance.suppressions_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SuppressionListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** | How many suppressions to return. | [optional][default to 50] |
| **offset** | **Integer** | How many suppressions to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SuppressionListApi5Envelope**](SuppressionListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## suppressions_post

> <SuppressionsAddedApi5Envelope> suppressions_post(suppressions_to_add, opts)

Add Suppressions

Suppresses up to 1,000 recipients for one specified reason. Required Access Level: ModifyContacts, ModifySuppressions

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

api_instance = ElasticEmail::SuppressionsApi.new
suppressions_to_add = ElasticEmail::SuppressionsToAdd.new({emails: ['emails_example'], type: ElasticEmail::SuppressionType::BOUNCED}) # SuppressionsToAdd | Addresses and the reason to suppress them.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add Suppressions
  result = api_instance.suppressions_post(suppressions_to_add, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_post: #{e}"
end
```

#### Using the suppressions_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SuppressionsAddedApi5Envelope>, Integer, Hash)> suppressions_post_with_http_info(suppressions_to_add, opts)

```ruby
begin
  # Add Suppressions
  data, status_code, headers = api_instance.suppressions_post_with_http_info(suppressions_to_add, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SuppressionsAddedApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **suppressions_to_add** | [**SuppressionsToAdd**](SuppressionsToAdd.md) | Addresses and the reason to suppress them. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SuppressionsAddedApi5Envelope**](SuppressionsAddedApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## suppressions_unsubscribes_get

> <SuppressionListApi5Envelope> suppressions_unsubscribes_get(opts)

List Unsubscribed Suppressions

Returns recipients who opted out of email. Required Access Level: ViewContacts, ViewSuppressions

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

api_instance = ElasticEmail::SuppressionsApi.new
opts = {
  search: 'search_example', # String | Optional text in the recipient address.
  limit: 56, # Integer | How many suppressions to return.
  offset: 56, # Integer | How many suppressions to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Unsubscribed Suppressions
  result = api_instance.suppressions_unsubscribes_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_unsubscribes_get: #{e}"
end
```

#### Using the suppressions_unsubscribes_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SuppressionListApi5Envelope>, Integer, Hash)> suppressions_unsubscribes_get_with_http_info(opts)

```ruby
begin
  # List Unsubscribed Suppressions
  data, status_code, headers = api_instance.suppressions_unsubscribes_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SuppressionListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_unsubscribes_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **search** | **String** | Optional text in the recipient address. | [optional] |
| **limit** | **Integer** | How many suppressions to return. | [optional][default to 50] |
| **offset** | **Integer** | How many suppressions to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SuppressionListApi5Envelope**](SuppressionListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## suppressions_unsubscribes_import_post

> <SuppressionImportApi5Envelope> suppressions_unsubscribes_import_post(body, opts)

Import Unsubscribed Suppressions

Imports a file of recipients who opted out of email. Send the file as the raw request body. Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. Required Access Level: ModifyContacts, ModifySuppressions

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

api_instance = ElasticEmail::SuppressionsApi.new
body = File.new('/path/to/some/file') # File | Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. File to import, sent as the whole body.
opts = {
  content_disposition: 'content_disposition_example', # String | The file's name, as attachment; filename=\"name.ext\" (or filename*= for a non-ASCII name).
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Import Unsubscribed Suppressions
  result = api_instance.suppressions_unsubscribes_import_post(body, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_unsubscribes_import_post: #{e}"
end
```

#### Using the suppressions_unsubscribes_import_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SuppressionImportApi5Envelope>, Integer, Hash)> suppressions_unsubscribes_import_post_with_http_info(body, opts)

```ruby
begin
  # Import Unsubscribed Suppressions
  data, status_code, headers = api_instance.suppressions_unsubscribes_import_post_with_http_info(body, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SuppressionImportApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_unsubscribes_import_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **body** | **File** | Send the file&#39;s raw bytes as the whole body, not JSON or multipart, with the file&#39;s own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation&#39;s other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. File to import, sent as the whole body. |  |
| **content_disposition** | **String** | The file&#39;s name, as attachment; filename&#x3D;\&quot;name.ext\&quot; (or filename*&#x3D; for a non-ASCII name). | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SuppressionImportApi5Envelope**](SuppressionImportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/octet-stream
- **Accept**: application/json, application/problem+json


## suppressions_unsubscribes_post

> <SuppressionsAddedApi5Envelope> suppressions_unsubscribes_post(emails_to_suppress, opts)

Add Unsubscribed Suppressions

Suppresses up to 1,000 recipients who opted out of email. Required Access Level: ModifyContacts, ModifySuppressions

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

api_instance = ElasticEmail::SuppressionsApi.new
emails_to_suppress = ElasticEmail::EmailsToSuppress.new({emails: ['emails_example']}) # EmailsToSuppress | Addresses to suppress.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add Unsubscribed Suppressions
  result = api_instance.suppressions_unsubscribes_post(emails_to_suppress, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_unsubscribes_post: #{e}"
end
```

#### Using the suppressions_unsubscribes_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SuppressionsAddedApi5Envelope>, Integer, Hash)> suppressions_unsubscribes_post_with_http_info(emails_to_suppress, opts)

```ruby
begin
  # Add Unsubscribed Suppressions
  data, status_code, headers = api_instance.suppressions_unsubscribes_post_with_http_info(emails_to_suppress, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SuppressionsAddedApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SuppressionsApi->suppressions_unsubscribes_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **emails_to_suppress** | [**EmailsToSuppress**](EmailsToSuppress.md) | Addresses to suppress. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SuppressionsAddedApi5Envelope**](SuppressionsAddedApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

