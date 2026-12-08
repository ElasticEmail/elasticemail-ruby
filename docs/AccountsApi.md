# ElasticEmail::AccountsApi

All URIs are relative to *https://api.elasticemail.com/v4*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**accounts_get**](AccountsApi.md#accounts_get) | **GET** /accounts | Load Available Accounts |


## accounts_get

> <Array<AccountSummary>> accounts_get(opts)

Load Available Accounts

Returns the authenticated account and, when permitted, its direct subaccounts. Required Access Level: ViewAccount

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

api_instance = ElasticEmail::AccountsApi.new
opts = {
  limit: 56, # Integer | Maximum number of accounts to return. Use 0 to return all accounts. Must not be negative.
  offset: 56 # Integer | Number of accounts to skip. Must not be negative.
}

begin
  # Load Available Accounts
  result = api_instance.accounts_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling AccountsApi->accounts_get: #{e}"
end
```

#### Using the accounts_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<AccountSummary>>, Integer, Hash)> accounts_get_with_http_info(opts)

```ruby
begin
  # Load Available Accounts
  data, status_code, headers = api_instance.accounts_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<AccountSummary>>
rescue ElasticEmail::ApiError => e
  puts "Error when calling AccountsApi->accounts_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** | Maximum number of accounts to return. Use 0 to return all accounts. Must not be negative. | [optional] |
| **offset** | **Integer** | Number of accounts to skip. Must not be negative. | [optional] |

### Return type

[**Array&lt;AccountSummary&gt;**](AccountSummary.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

