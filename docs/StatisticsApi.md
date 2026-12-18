# ElasticEmail::StatisticsApi

All URIs are relative to *https://api.elasticemail.com/v5*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**statistics_campaigns_by_name_get**](StatisticsApi.md#statistics_campaigns_by_name_get) | **GET** /statistics/campaigns/{name} | Load Campaign Statistics |
| [**statistics_campaigns_get**](StatisticsApi.md#statistics_campaigns_get) | **GET** /statistics/campaigns | List Campaign Statistics |
| [**statistics_channels_by_name_get**](StatisticsApi.md#statistics_channels_by_name_get) | **GET** /statistics/channels/{name} | Load Channel Statistics |
| [**statistics_channels_get**](StatisticsApi.md#statistics_channels_get) | **GET** /statistics/channels | List Channel Statistics |
| [**statistics_get**](StatisticsApi.md#statistics_get) | **GET** /statistics | Load Account Statistics |


## statistics_campaigns_by_name_get

> <ChannelStatisticsSummaryApi5Envelope> statistics_campaigns_by_name_get(name, opts)

Load Campaign Statistics

Returns delivery and engagement totals for one campaign. Required Access Level: ViewChannels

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

api_instance = ElasticEmail::StatisticsApi.new
name = 'name_example' # String | Name of the campaign to retrieve.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Load Campaign Statistics
  result = api_instance.statistics_campaigns_by_name_get(name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling StatisticsApi->statistics_campaigns_by_name_get: #{e}"
end
```

#### Using the statistics_campaigns_by_name_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ChannelStatisticsSummaryApi5Envelope>, Integer, Hash)> statistics_campaigns_by_name_get_with_http_info(name, opts)

```ruby
begin
  # Load Campaign Statistics
  data, status_code, headers = api_instance.statistics_campaigns_by_name_get_with_http_info(name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ChannelStatisticsSummaryApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling StatisticsApi->statistics_campaigns_by_name_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | Name of the campaign to retrieve. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ChannelStatisticsSummaryApi5Envelope**](ChannelStatisticsSummaryApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## statistics_campaigns_get

> <ChannelStatisticsSummaryListApi5Envelope> statistics_campaigns_get(opts)

List Campaign Statistics

Returns statistics for the account's campaigns. Follow the page.next operation when page.has_more is true. Required Access Level: ViewChannels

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

api_instance = ElasticEmail::StatisticsApi.new
opts = {
  limit: 56, # Integer | How many campaign statistics to return.
  offset: 56, # Integer | How many campaign statistics to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Campaign Statistics
  result = api_instance.statistics_campaigns_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling StatisticsApi->statistics_campaigns_get: #{e}"
end
```

#### Using the statistics_campaigns_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ChannelStatisticsSummaryListApi5Envelope>, Integer, Hash)> statistics_campaigns_get_with_http_info(opts)

```ruby
begin
  # List Campaign Statistics
  data, status_code, headers = api_instance.statistics_campaigns_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ChannelStatisticsSummaryListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling StatisticsApi->statistics_campaigns_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** | How many campaign statistics to return. | [optional][default to 50] |
| **offset** | **Integer** | How many campaign statistics to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ChannelStatisticsSummaryListApi5Envelope**](ChannelStatisticsSummaryListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## statistics_channels_by_name_get

> <ChannelStatisticsSummaryApi5Envelope> statistics_channels_by_name_get(name, opts)

Load Channel Statistics

Returns delivery and engagement totals for one named channel. Required Access Level: ViewChannels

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

api_instance = ElasticEmail::StatisticsApi.new
name = 'name_example' # String | Name of the channel to retrieve.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Load Channel Statistics
  result = api_instance.statistics_channels_by_name_get(name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling StatisticsApi->statistics_channels_by_name_get: #{e}"
end
```

#### Using the statistics_channels_by_name_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ChannelStatisticsSummaryApi5Envelope>, Integer, Hash)> statistics_channels_by_name_get_with_http_info(name, opts)

```ruby
begin
  # Load Channel Statistics
  data, status_code, headers = api_instance.statistics_channels_by_name_get_with_http_info(name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ChannelStatisticsSummaryApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling StatisticsApi->statistics_channels_by_name_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | Name of the channel to retrieve. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ChannelStatisticsSummaryApi5Envelope**](ChannelStatisticsSummaryApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## statistics_channels_get

> <ChannelStatisticsSummaryListApi5Envelope> statistics_channels_get(opts)

List Channel Statistics

Returns statistics for the account's active non-campaign channels. Follow the page.next operation when page.has_more is true. Required Access Level: ViewChannels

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

api_instance = ElasticEmail::StatisticsApi.new
opts = {
  limit: 56, # Integer | How many channel statistics to return.
  offset: 56, # Integer | How many channel statistics to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Channel Statistics
  result = api_instance.statistics_channels_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling StatisticsApi->statistics_channels_get: #{e}"
end
```

#### Using the statistics_channels_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ChannelStatisticsSummaryListApi5Envelope>, Integer, Hash)> statistics_channels_get_with_http_info(opts)

```ruby
begin
  # List Channel Statistics
  data, status_code, headers = api_instance.statistics_channels_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ChannelStatisticsSummaryListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling StatisticsApi->statistics_channels_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** | How many channel statistics to return. | [optional][default to 50] |
| **offset** | **Integer** | How many channel statistics to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ChannelStatisticsSummaryListApi5Envelope**](ChannelStatisticsSummaryListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## statistics_get

> <StatisticsSummaryApi5Envelope> statistics_get(from, opts)

Load Account Statistics

Returns aggregate account statistics for whole UTC calendar days from from through to, inclusive. When to is omitted, the range ends on the current UTC day. Required Access Level: ViewReports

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

api_instance = ElasticEmail::StatisticsApi.new
from = Time.parse('2013-10-20T19:20:30+01:00') # Time | UTC date and time. Its UTC calendar day is included as the first day in the range.
opts = {
  to: Time.parse('2013-10-20T19:20:30+01:00'), # Time | Optional UTC date and time. Its UTC calendar day is included as the last day in the range; it must be later than from.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Load Account Statistics
  result = api_instance.statistics_get(from, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling StatisticsApi->statistics_get: #{e}"
end
```

#### Using the statistics_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<StatisticsSummaryApi5Envelope>, Integer, Hash)> statistics_get_with_http_info(from, opts)

```ruby
begin
  # Load Account Statistics
  data, status_code, headers = api_instance.statistics_get_with_http_info(from, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <StatisticsSummaryApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling StatisticsApi->statistics_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **from** | **Time** | UTC date and time. Its UTC calendar day is included as the first day in the range. |  |
| **to** | **Time** | Optional UTC date and time. Its UTC calendar day is included as the last day in the range; it must be later than from. | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**StatisticsSummaryApi5Envelope**](StatisticsSummaryApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

