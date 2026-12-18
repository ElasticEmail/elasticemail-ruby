# ElasticEmail::SegmentsApi

All URIs are relative to *https://api.elasticemail.com/v5*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**segments_by_segmentname_delete**](SegmentsApi.md#segments_by_segmentname_delete) | **DELETE** /segments/{segmentName} | Delete Segment |
| [**segments_by_segmentname_get**](SegmentsApi.md#segments_by_segmentname_get) | **GET** /segments/{segmentName} | Get Segment |
| [**segments_by_segmentname_patch**](SegmentsApi.md#segments_by_segmentname_patch) | **PATCH** /segments/{segmentName} | Update Segment |
| [**segments_get**](SegmentsApi.md#segments_get) | **GET** /segments | List Segments |
| [**segments_post**](SegmentsApi.md#segments_post) | **POST** /segments | Add Segment |


## segments_by_segmentname_delete

> <Api5Envelope> segments_by_segmentname_delete(segment_name, opts)

Delete Segment

Permanently deletes a segment. Its contacts are not changed. The built-in segment 'All Contacts' cannot be deleted. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::SegmentsApi.new
segment_name = 'segment_name_example' # String | Exact segment name.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Delete Segment
  result = api_instance.segments_by_segmentname_delete(segment_name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SegmentsApi->segments_by_segmentname_delete: #{e}"
end
```

#### Using the segments_by_segmentname_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Api5Envelope>, Integer, Hash)> segments_by_segmentname_delete_with_http_info(segment_name, opts)

```ruby
begin
  # Delete Segment
  data, status_code, headers = api_instance.segments_by_segmentname_delete_with_http_info(segment_name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Api5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SegmentsApi->segments_by_segmentname_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **segment_name** | **String** | Exact segment name. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## segments_by_segmentname_get

> <SegmentDetailsApi5Envelope> segments_by_segmentname_get(segment_name, opts)

Get Segment

Returns one segment. The name 'All Contacts' returns the built-in segment of every contact, which every account has. An account without marketing features has no other segments. Required Access Level: ViewContacts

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

api_instance = ElasticEmail::SegmentsApi.new
segment_name = 'segment_name_example' # String | Exact segment name.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Get Segment
  result = api_instance.segments_by_segmentname_get(segment_name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SegmentsApi->segments_by_segmentname_get: #{e}"
end
```

#### Using the segments_by_segmentname_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SegmentDetailsApi5Envelope>, Integer, Hash)> segments_by_segmentname_get_with_http_info(segment_name, opts)

```ruby
begin
  # Get Segment
  data, status_code, headers = api_instance.segments_by_segmentname_get_with_http_info(segment_name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SegmentDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SegmentsApi->segments_by_segmentname_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **segment_name** | **String** | Exact segment name. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SegmentDetailsApi5Envelope**](SegmentDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## segments_by_segmentname_patch

> <SegmentDetailsApi5Envelope> segments_by_segmentname_patch(segment_name, segment_changes, opts)

Update Segment

Renames a segment or changes its rule. Only the fields in the body change: a field left out, or sent as null, keeps its current value. A new rule needs at least one complete condition, as when the segment is created. Campaigns that use the segment follow a rename. The built-in segment 'All Contacts' cannot be changed. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::SegmentsApi.new
segment_name = 'segment_name_example' # String | Exact current segment name.
segment_changes = ElasticEmail::SegmentChanges.new # SegmentChanges | Values to change.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Update Segment
  result = api_instance.segments_by_segmentname_patch(segment_name, segment_changes, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SegmentsApi->segments_by_segmentname_patch: #{e}"
end
```

#### Using the segments_by_segmentname_patch_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SegmentDetailsApi5Envelope>, Integer, Hash)> segments_by_segmentname_patch_with_http_info(segment_name, segment_changes, opts)

```ruby
begin
  # Update Segment
  data, status_code, headers = api_instance.segments_by_segmentname_patch_with_http_info(segment_name, segment_changes, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SegmentDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SegmentsApi->segments_by_segmentname_patch_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **segment_name** | **String** | Exact current segment name. |  |
| **segment_changes** | [**SegmentChanges**](SegmentChanges.md) | Values to change. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SegmentDetailsApi5Envelope**](SegmentDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## segments_get

> <SegmentDetailsListApi5Envelope> segments_get(opts)

List Segments

Returns the account's segments, oldest first. The built-in segment 'All Contacts' is not listed; read it by name. An account without marketing features has no segments. Required Access Level: ViewContacts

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

api_instance = ElasticEmail::SegmentsApi.new
opts = {
  limit: 56, # Integer | How many segments to return.
  offset: 56, # Integer | How many segments to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Segments
  result = api_instance.segments_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SegmentsApi->segments_get: #{e}"
end
```

#### Using the segments_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SegmentDetailsListApi5Envelope>, Integer, Hash)> segments_get_with_http_info(opts)

```ruby
begin
  # List Segments
  data, status_code, headers = api_instance.segments_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SegmentDetailsListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SegmentsApi->segments_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** | How many segments to return. | [optional][default to 50] |
| **offset** | **Integer** | How many segments to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SegmentDetailsListApi5Envelope**](SegmentDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## segments_post

> <SegmentDetailsApi5Envelope> segments_post(segment_to_add, opts)

Add Segment

Creates a segment from a rule with at least one complete condition. A rule with none, such as All, would select every contact and is refused: campaigns reach every contact through the built-in segment 'All Contacts'. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::SegmentsApi.new
segment_to_add = ElasticEmail::SegmentToAdd.new({name: 'name_example', rule: 'rule_example'}) # SegmentToAdd | The segment to create.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add Segment
  result = api_instance.segments_post(segment_to_add, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SegmentsApi->segments_post: #{e}"
end
```

#### Using the segments_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SegmentDetailsApi5Envelope>, Integer, Hash)> segments_post_with_http_info(segment_to_add, opts)

```ruby
begin
  # Add Segment
  data, status_code, headers = api_instance.segments_post_with_http_info(segment_to_add, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SegmentDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SegmentsApi->segments_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **segment_to_add** | [**SegmentToAdd**](SegmentToAdd.md) | The segment to create. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SegmentDetailsApi5Envelope**](SegmentDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

