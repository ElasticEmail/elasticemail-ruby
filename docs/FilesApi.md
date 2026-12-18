# ElasticEmail::FilesApi

All URIs are relative to *https://api.elasticemail.com/v5*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**files_by_name_delete**](FilesApi.md#files_by_name_delete) | **DELETE** /files/{name} | Delete File |
| [**files_by_name_get**](FilesApi.md#files_by_name_get) | **GET** /files/{name} | Download File |
| [**files_by_name_info_get**](FilesApi.md#files_by_name_info_get) | **GET** /files/{name}/info | Load File Details |
| [**files_get**](FilesApi.md#files_get) | **GET** /files | List Files |
| [**files_post**](FilesApi.md#files_post) | **POST** /files | Upload File |


## files_by_name_delete

> <Api5Envelope> files_by_name_delete(name, opts)

Delete File

Permanently deletes all of the account's files with the given name, including any historical duplicates. Required Access Level: ModifyFiles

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

api_instance = ElasticEmail::FilesApi.new
name = 'name_example' # String | Name of the files to delete. Every file with this name on the account is removed.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Delete File
  result = api_instance.files_by_name_delete(name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling FilesApi->files_by_name_delete: #{e}"
end
```

#### Using the files_by_name_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Api5Envelope>, Integer, Hash)> files_by_name_delete_with_http_info(name, opts)

```ruby
begin
  # Delete File
  data, status_code, headers = api_instance.files_by_name_delete_with_http_info(name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Api5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling FilesApi->files_by_name_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | Name of the files to delete. Every file with this name on the account is removed. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## files_by_name_get

> File files_by_name_get(name, opts)

Download File

Downloads the file bytes. Errors are returned as problem responses instead of file content. Required Access Level: ViewFiles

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

api_instance = ElasticEmail::FilesApi.new
name = 'name_example' # String | Name of the file to download.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Download File
  result = api_instance.files_by_name_get(name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling FilesApi->files_by_name_get: #{e}"
end
```

#### Using the files_by_name_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(File, Integer, Hash)> files_by_name_get_with_http_info(name, opts)

```ruby
begin
  # Download File
  data, status_code, headers = api_instance.files_by_name_get_with_http_info(name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => File
rescue ElasticEmail::ApiError => e
  puts "Error when calling FilesApi->files_by_name_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | Name of the file to download. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

**File**

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/*, application/problem+json


## files_by_name_info_get

> <StoredFileApi5Envelope> files_by_name_info_get(name, opts)

Load File Details

Returns metadata for a file owned by the account. Required Access Level: ViewFiles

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

api_instance = ElasticEmail::FilesApi.new
name = 'name_example' # String | Name of the file.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Load File Details
  result = api_instance.files_by_name_info_get(name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling FilesApi->files_by_name_info_get: #{e}"
end
```

#### Using the files_by_name_info_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<StoredFileApi5Envelope>, Integer, Hash)> files_by_name_info_get_with_http_info(name, opts)

```ruby
begin
  # Load File Details
  data, status_code, headers = api_instance.files_by_name_info_get_with_http_info(name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <StoredFileApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling FilesApi->files_by_name_info_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | Name of the file. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**StoredFileApi5Envelope**](StoredFileApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## files_get

> <StoredFileListApi5Envelope> files_get(opts)

List Files

Returns a page of files owned by the account, ordered by creation ID ascending. Required Access Level: ViewFiles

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

api_instance = ElasticEmail::FilesApi.new
opts = {
  limit: 56, # Integer | Maximum number of files to return.
  offset: 56, # Integer | Number of files to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Files
  result = api_instance.files_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling FilesApi->files_get: #{e}"
end
```

#### Using the files_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<StoredFileListApi5Envelope>, Integer, Hash)> files_get_with_http_info(opts)

```ruby
begin
  # List Files
  data, status_code, headers = api_instance.files_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <StoredFileListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling FilesApi->files_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** | Maximum number of files to return. | [optional][default to 50] |
| **offset** | **Integer** | Number of files to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**StoredFileListApi5Envelope**](StoredFileListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## files_post

> <StoredFileApi5Envelope> files_post(body, opts)

Upload File

Uploads one file sent as the raw request body, with its name in Content-Disposition. Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. Required Access Level: ModifyFiles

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

api_instance = ElasticEmail::FilesApi.new
body = File.new('/path/to/some/file') # File | Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. File sent as the whole body, with its name in Content-Disposition.
opts = {
  content_disposition: 'content_disposition_example', # String | The file's name, as attachment; filename=\"name.ext\" (or filename*= for a non-ASCII name).
  expires_after_days: 56, # Integer | Days to retain the file; defaults to 35. A value of zero or less means no expiry.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Upload File
  result = api_instance.files_post(body, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling FilesApi->files_post: #{e}"
end
```

#### Using the files_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<StoredFileApi5Envelope>, Integer, Hash)> files_post_with_http_info(body, opts)

```ruby
begin
  # Upload File
  data, status_code, headers = api_instance.files_post_with_http_info(body, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <StoredFileApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling FilesApi->files_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **body** | **File** | Send the file&#39;s raw bytes as the whole body, not JSON or multipart, with the file&#39;s own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation&#39;s other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. File sent as the whole body, with its name in Content-Disposition. |  |
| **content_disposition** | **String** | The file&#39;s name, as attachment; filename&#x3D;\&quot;name.ext\&quot; (or filename*&#x3D; for a non-ASCII name). | [optional] |
| **expires_after_days** | **Integer** | Days to retain the file; defaults to 35. A value of zero or less means no expiry. | [optional][default to 35] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**StoredFileApi5Envelope**](StoredFileApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/octet-stream
- **Accept**: application/json, application/problem+json

