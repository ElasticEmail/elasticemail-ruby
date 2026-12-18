# ElasticEmail::VerificationsApi

All URIs are relative to *https://api.elasticemail.com/v5*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**verifications_by_email_delete**](VerificationsApi.md#verifications_by_email_delete) | **DELETE** /verifications/{email} | Delete Email Verification |
| [**verifications_by_email_get**](VerificationsApi.md#verifications_by_email_get) | **GET** /verifications/{email} | Get Email Verification |
| [**verifications_by_email_post**](VerificationsApi.md#verifications_by_email_post) | **POST** /verifications/{email} | Verify Email |
| [**verifications_files_by_id_delete**](VerificationsApi.md#verifications_files_by_id_delete) | **DELETE** /verifications/files/{id} | Delete Verification File |
| [**verifications_files_by_id_download_get**](VerificationsApi.md#verifications_files_by_id_download_get) | **GET** /verifications/files/{id}/download | Get Verification File Download |
| [**verifications_files_by_id_get**](VerificationsApi.md#verifications_files_by_id_get) | **GET** /verifications/files/{id} | Get Verification File |
| [**verifications_files_by_id_results_get**](VerificationsApi.md#verifications_files_by_id_results_get) | **GET** /verifications/files/{id}/results | List Verification File Results |
| [**verifications_files_by_id_start_post**](VerificationsApi.md#verifications_files_by_id_start_post) | **POST** /verifications/files/{id}/start | Start Verification File |
| [**verifications_files_get**](VerificationsApi.md#verifications_files_get) | **GET** /verifications/files | List Verification Files |
| [**verifications_files_post**](VerificationsApi.md#verifications_files_post) | **POST** /verifications/files | Upload Verification File |
| [**verifications_get**](VerificationsApi.md#verifications_get) | **GET** /verifications | List Email Verifications |


## verifications_by_email_delete

> <EmailVerificationApi5Envelope> verifications_by_email_delete(email, opts)

Delete Email Verification

Permanently deletes the recorded result for one email address. Required Access Level: VerifyEmails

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

api_instance = ElasticEmail::VerificationsApi.new
email = 'email_example' # String | Email address whose result to delete.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Delete Email Verification
  result = api_instance.verifications_by_email_delete(email, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_by_email_delete: #{e}"
end
```

#### Using the verifications_by_email_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EmailVerificationApi5Envelope>, Integer, Hash)> verifications_by_email_delete_with_http_info(email, opts)

```ruby
begin
  # Delete Email Verification
  data, status_code, headers = api_instance.verifications_by_email_delete_with_http_info(email, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EmailVerificationApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_by_email_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | Email address whose result to delete. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EmailVerificationApi5Envelope**](EmailVerificationApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## verifications_by_email_get

> <EmailVerificationApi5Envelope> verifications_by_email_get(email, opts)

Get Email Verification

Returns the recorded result for one email address. Required Access Level: ViewVerifyEmails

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

api_instance = ElasticEmail::VerificationsApi.new
email = 'email_example' # String | Email address whose result to return.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Get Email Verification
  result = api_instance.verifications_by_email_get(email, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_by_email_get: #{e}"
end
```

#### Using the verifications_by_email_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EmailVerificationApi5Envelope>, Integer, Hash)> verifications_by_email_get_with_http_info(email, opts)

```ruby
begin
  # Get Email Verification
  data, status_code, headers = api_instance.verifications_by_email_get_with_http_info(email, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EmailVerificationApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_by_email_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | Email address whose result to return. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EmailVerificationApi5Envelope**](EmailVerificationApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## verifications_by_email_post

> <EmailVerificationApi5Envelope> verifications_by_email_post(email, opts)

Verify Email

Verifies one email address immediately and records its result for later retrieval. Required Access Level: VerifyEmails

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

api_instance = ElasticEmail::VerificationsApi.new
email = 'email_example' # String | Email address to verify.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Verify Email
  result = api_instance.verifications_by_email_post(email, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_by_email_post: #{e}"
end
```

#### Using the verifications_by_email_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EmailVerificationApi5Envelope>, Integer, Hash)> verifications_by_email_post_with_http_info(email, opts)

```ruby
begin
  # Verify Email
  data, status_code, headers = api_instance.verifications_by_email_post_with_http_info(email, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EmailVerificationApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_by_email_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | Email address to verify. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EmailVerificationApi5Envelope**](EmailVerificationApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## verifications_files_by_id_delete

> <VerificationFileApi5Envelope> verifications_files_by_id_delete(id, opts)

Delete Verification File

Permanently deletes an uploaded verification file and its results. Required Access Level: VerifyEmails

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

api_instance = ElasticEmail::VerificationsApi.new
id = 'id_example' # String | Verification file identifier.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Delete Verification File
  result = api_instance.verifications_files_by_id_delete(id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_files_by_id_delete: #{e}"
end
```

#### Using the verifications_files_by_id_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<VerificationFileApi5Envelope>, Integer, Hash)> verifications_files_by_id_delete_with_http_info(id, opts)

```ruby
begin
  # Delete Verification File
  data, status_code, headers = api_instance.verifications_files_by_id_delete_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <VerificationFileApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_files_by_id_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Verification file identifier. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**VerificationFileApi5Envelope**](VerificationFileApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## verifications_files_by_id_download_get

> <VerificationFileDownloadApi5Envelope> verifications_files_by_id_download_get(id, opts)

Get Verification File Download

Returns the direct ZIP download URL for a completed verification file. This preserves the v5 JSON envelope while the result itself stays binary. Required Access Level: ViewVerifyEmails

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

api_instance = ElasticEmail::VerificationsApi.new
id = 'id_example' # String | Completed verification file identifier.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Get Verification File Download
  result = api_instance.verifications_files_by_id_download_get(id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_files_by_id_download_get: #{e}"
end
```

#### Using the verifications_files_by_id_download_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<VerificationFileDownloadApi5Envelope>, Integer, Hash)> verifications_files_by_id_download_get_with_http_info(id, opts)

```ruby
begin
  # Get Verification File Download
  data, status_code, headers = api_instance.verifications_files_by_id_download_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <VerificationFileDownloadApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_files_by_id_download_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Completed verification file identifier. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**VerificationFileDownloadApi5Envelope**](VerificationFileDownloadApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## verifications_files_by_id_get

> <VerificationFileApi5Envelope> verifications_files_by_id_get(id, opts)

Get Verification File

Returns a verification file's state. While it is processing, follow poll; when complete, follow the results or download step. Required Access Level: ViewVerifyEmails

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

api_instance = ElasticEmail::VerificationsApi.new
id = 'id_example' # String | Verification file identifier.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Get Verification File
  result = api_instance.verifications_files_by_id_get(id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_files_by_id_get: #{e}"
end
```

#### Using the verifications_files_by_id_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<VerificationFileApi5Envelope>, Integer, Hash)> verifications_files_by_id_get_with_http_info(id, opts)

```ruby
begin
  # Get Verification File
  data, status_code, headers = api_instance.verifications_files_by_id_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <VerificationFileApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_files_by_id_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Verification file identifier. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**VerificationFileApi5Envelope**](VerificationFileApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## verifications_files_by_id_results_get

> <EmailVerificationListApi5Envelope> verifications_files_by_id_results_get(id, opts)

List Verification File Results

Returns a page of verified addresses from a completed verification file. When the file is still processing, follow poll on the empty page. Required Access Level: ViewVerifyEmails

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

api_instance = ElasticEmail::VerificationsApi.new
id = 'id_example' # String | Verification file identifier.
opts = {
  limit: 56, # Integer | Maximum number of result rows to return.
  offset: 56, # Integer | Number of result rows to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Verification File Results
  result = api_instance.verifications_files_by_id_results_get(id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_files_by_id_results_get: #{e}"
end
```

#### Using the verifications_files_by_id_results_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EmailVerificationListApi5Envelope>, Integer, Hash)> verifications_files_by_id_results_get_with_http_info(id, opts)

```ruby
begin
  # List Verification File Results
  data, status_code, headers = api_instance.verifications_files_by_id_results_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EmailVerificationListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_files_by_id_results_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Verification file identifier. |  |
| **limit** | **Integer** | Maximum number of result rows to return. | [optional][default to 50] |
| **offset** | **Integer** | Number of result rows to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EmailVerificationListApi5Envelope**](EmailVerificationListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## verifications_files_by_id_start_post

> <VerificationFileStartApi5Envelope> verifications_files_by_id_start_post(id, opts)

Start Verification File

Starts asynchronous verification of an uploaded file. This consumes verification credits; follow poll until the file completes. Required Access Level: VerifyEmails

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

api_instance = ElasticEmail::VerificationsApi.new
id = 'id_example' # String | Verification file identifier.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Start Verification File
  result = api_instance.verifications_files_by_id_start_post(id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_files_by_id_start_post: #{e}"
end
```

#### Using the verifications_files_by_id_start_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<VerificationFileStartApi5Envelope>, Integer, Hash)> verifications_files_by_id_start_post_with_http_info(id, opts)

```ruby
begin
  # Start Verification File
  data, status_code, headers = api_instance.verifications_files_by_id_start_post_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <VerificationFileStartApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_files_by_id_start_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Verification file identifier. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**VerificationFileStartApi5Envelope**](VerificationFileStartApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## verifications_files_get

> <VerificationFileListApi5Envelope> verifications_files_get(opts)

List Verification Files

Returns a page of uploaded verification files. Follow the page.next operation when page.has_more is true. Required Access Level: ViewVerifyEmails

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

api_instance = ElasticEmail::VerificationsApi.new
opts = {
  limit: 56, # Integer | Maximum number of files to return.
  offset: 56, # Integer | Number of files to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Verification Files
  result = api_instance.verifications_files_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_files_get: #{e}"
end
```

#### Using the verifications_files_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<VerificationFileListApi5Envelope>, Integer, Hash)> verifications_files_get_with_http_info(opts)

```ruby
begin
  # List Verification Files
  data, status_code, headers = api_instance.verifications_files_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <VerificationFileListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_files_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** | Maximum number of files to return. | [optional][default to 50] |
| **offset** | **Integer** | Number of files to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**VerificationFileListApi5Envelope**](VerificationFileListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## verifications_files_post

> <VerificationFileApi5Envelope> verifications_files_post(body, opts)

Upload Verification File

Uploads a CSV file with an email or e-mail column. Send the file's raw bytes as the whole request body, then follow the start step. Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. Required Access Level: VerifyEmails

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

api_instance = ElasticEmail::VerificationsApi.new
body = File.new('/path/to/some/file') # File | Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. CSV file sent as the raw request body.
opts = {
  content_disposition: 'content_disposition_example', # String | The file's name, as attachment; filename=\"name.ext\" (or filename*= for a non-ASCII name).
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Upload Verification File
  result = api_instance.verifications_files_post(body, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_files_post: #{e}"
end
```

#### Using the verifications_files_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<VerificationFileApi5Envelope>, Integer, Hash)> verifications_files_post_with_http_info(body, opts)

```ruby
begin
  # Upload Verification File
  data, status_code, headers = api_instance.verifications_files_post_with_http_info(body, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <VerificationFileApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_files_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **body** | **File** | Send the file&#39;s raw bytes as the whole body, not JSON or multipart, with the file&#39;s own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation&#39;s other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. CSV file sent as the raw request body. |  |
| **content_disposition** | **String** | The file&#39;s name, as attachment; filename&#x3D;\&quot;name.ext\&quot; (or filename*&#x3D; for a non-ASCII name). | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**VerificationFileApi5Envelope**](VerificationFileApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/octet-stream
- **Accept**: application/json, application/problem+json


## verifications_get

> <EmailVerificationListApi5Envelope> verifications_get(opts)

List Email Verifications

Returns a page of the account's recorded single-email verification results. Required Access Level: ViewVerifyEmails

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

api_instance = ElasticEmail::VerificationsApi.new
opts = {
  limit: 56, # Integer | Maximum number of results to return.
  offset: 56, # Integer | Number of results to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Email Verifications
  result = api_instance.verifications_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_get: #{e}"
end
```

#### Using the verifications_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EmailVerificationListApi5Envelope>, Integer, Hash)> verifications_get_with_http_info(opts)

```ruby
begin
  # List Email Verifications
  data, status_code, headers = api_instance.verifications_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EmailVerificationListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling VerificationsApi->verifications_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** | Maximum number of results to return. | [optional][default to 50] |
| **offset** | **Integer** | Number of results to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**EmailVerificationListApi5Envelope**](EmailVerificationListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

