# ElasticEmail::AccountApi

All URIs are relative to *https://api.elasticemail.com/v4*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**account_get**](AccountApi.md#account_get) | **GET** /account | Load Account |


## account_get

> <Account> account_get

Load Account

Loads public information about the account authorized by the API key. Required Access Level: ViewAccount

### Examples

```ruby
require 'time'
require 'ElasticEmail'
# setup authorization
ElasticEmail.configure do |config|
  # Configure API key authorization: apikey
  config.api_key['X-ElasticEmail-ApiKey'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-ElasticEmail-ApiKey'] = 'Bearer'
end

api_instance = ElasticEmail::AccountApi.new

begin
  # Load Account
  result = api_instance.account_get
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling AccountApi->account_get: #{e}"
end
```

#### Using the account_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Account>, Integer, Hash)> account_get_with_http_info

```ruby
begin
  # Load Account
  data, status_code, headers = api_instance.account_get_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Account>
rescue ElasticEmail::ApiError => e
  puts "Error when calling AccountApi->account_get_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**Account**](Account.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

