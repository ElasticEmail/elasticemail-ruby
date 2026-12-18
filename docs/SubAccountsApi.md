# ElasticEmail::SubAccountsApi

All URIs are relative to *https://api.elasticemail.com/v5*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**subaccounts_by_email_credits_patch**](SubAccountsApi.md#subaccounts_by_email_credits_patch) | **PATCH** /subaccounts/{email}/credits | Change Subaccount Credits |
| [**subaccounts_by_email_delete**](SubAccountsApi.md#subaccounts_by_email_delete) | **DELETE** /subaccounts/{email} | Request Subaccount Deletion |
| [**subaccounts_by_email_get**](SubAccountsApi.md#subaccounts_by_email_get) | **GET** /subaccounts/{email} | Load Subaccount |
| [**subaccounts_by_email_settings_email_patch**](SubAccountsApi.md#subaccounts_by_email_settings_email_patch) | **PATCH** /subaccounts/{email}/settings/email | Update Subaccount Email Settings |
| [**subaccounts_get**](SubAccountsApi.md#subaccounts_get) | **GET** /subaccounts | List Subaccounts |
| [**subaccounts_post**](SubAccountsApi.md#subaccounts_post) | **POST** /subaccounts | Add Subaccount |


## subaccounts_by_email_credits_patch

> <Api5Envelope> subaccounts_by_email_credits_patch(email, credit_change, opts)

Change Subaccount Credits

Adds or subtracts email credits. When idempotency is enabled, an Idempotency-Key replays the response to a completed matching request. If the result is not confirmed, check the balance before attempting the change again. Required Access Level: ModifySubAccounts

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

api_instance = ElasticEmail::SubAccountsApi.new
email = 'email_example' # String | The subaccount's email address.
credit_change = ElasticEmail::CreditChange.new({credits: 37}) # CreditChange | The credit adjustment and optional note.
opts = {
  idempotency_key: '6f1c2a7e-3b4d-4e8f-9a1b-2c3d4e5f6a7b', # String | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Change Subaccount Credits
  result = api_instance.subaccounts_by_email_credits_patch(email, credit_change, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SubAccountsApi->subaccounts_by_email_credits_patch: #{e}"
end
```

#### Using the subaccounts_by_email_credits_patch_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Api5Envelope>, Integer, Hash)> subaccounts_by_email_credits_patch_with_http_info(email, credit_change, opts)

```ruby
begin
  # Change Subaccount Credits
  data, status_code, headers = api_instance.subaccounts_by_email_credits_patch_with_http_info(email, credit_change, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Api5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SubAccountsApi->subaccounts_by_email_credits_patch_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | The subaccount&#39;s email address. |  |
| **credit_change** | [**CreditChange**](CreditChange.md) | The credit adjustment and optional note. |  |
| **idempotency_key** | **String** | Makes a retry of this request safe. A repeated request with the same key and the same body gets the stored response of the first one and is not executed again. Generate a new key, e.g. a UUID v4, for each request and reuse it only to retry that request. Keys are scoped to the account and kept for 24 hours after the first request. | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## subaccounts_by_email_delete

> <Api5Envelope> subaccounts_by_email_delete(email, opts)

Request Subaccount Deletion

Sends a deletion confirmation email for a subaccount belonging to the caller. The subaccount is not deleted by this request; deletion requires confirmation through the email. Required Access Level: ModifySubAccounts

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

api_instance = ElasticEmail::SubAccountsApi.new
email = 'email_example' # String | The subaccount's email address.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Request Subaccount Deletion
  result = api_instance.subaccounts_by_email_delete(email, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SubAccountsApi->subaccounts_by_email_delete: #{e}"
end
```

#### Using the subaccounts_by_email_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Api5Envelope>, Integer, Hash)> subaccounts_by_email_delete_with_http_info(email, opts)

```ruby
begin
  # Request Subaccount Deletion
  data, status_code, headers = api_instance.subaccounts_by_email_delete_with_http_info(email, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Api5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SubAccountsApi->subaccounts_by_email_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | The subaccount&#39;s email address. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## subaccounts_by_email_get

> <SubaccountDetailsApi5Envelope> subaccounts_by_email_get(email, opts)

Load Subaccount

Returns a subaccount belonging to the caller. API keys are not included. Required Access Level: ViewSubAccounts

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

api_instance = ElasticEmail::SubAccountsApi.new
email = 'email_example' # String | The subaccount's email address.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Load Subaccount
  result = api_instance.subaccounts_by_email_get(email, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SubAccountsApi->subaccounts_by_email_get: #{e}"
end
```

#### Using the subaccounts_by_email_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SubaccountDetailsApi5Envelope>, Integer, Hash)> subaccounts_by_email_get_with_http_info(email, opts)

```ruby
begin
  # Load Subaccount
  data, status_code, headers = api_instance.subaccounts_by_email_get_with_http_info(email, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SubaccountDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SubAccountsApi->subaccounts_by_email_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | The subaccount&#39;s email address. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SubaccountDetailsApi5Envelope**](SubaccountDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## subaccounts_by_email_settings_email_patch

> <SubaccountDetailsApi5Envelope> subaccounts_by_email_settings_email_patch(email, email_settings_changes, opts)

Update Subaccount Email Settings

Changes selected email settings. Omitted or null fields keep their current values. Required Access Level: ModifySubAccounts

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

api_instance = ElasticEmail::SubAccountsApi.new
email = 'email_example' # String | The subaccount's email address.
email_settings_changes = ElasticEmail::EmailSettingsChanges.new # EmailSettingsChanges | The settings to change.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Update Subaccount Email Settings
  result = api_instance.subaccounts_by_email_settings_email_patch(email, email_settings_changes, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SubAccountsApi->subaccounts_by_email_settings_email_patch: #{e}"
end
```

#### Using the subaccounts_by_email_settings_email_patch_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SubaccountDetailsApi5Envelope>, Integer, Hash)> subaccounts_by_email_settings_email_patch_with_http_info(email, email_settings_changes, opts)

```ruby
begin
  # Update Subaccount Email Settings
  data, status_code, headers = api_instance.subaccounts_by_email_settings_email_patch_with_http_info(email, email_settings_changes, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SubaccountDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SubAccountsApi->subaccounts_by_email_settings_email_patch_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | The subaccount&#39;s email address. |  |
| **email_settings_changes** | [**EmailSettingsChanges**](EmailSettingsChanges.md) | The settings to change. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SubaccountDetailsApi5Envelope**](SubaccountDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## subaccounts_get

> <SubaccountDetailsListApi5Envelope> subaccounts_get(opts)

List Subaccounts

Returns a page of the caller's subaccounts without API keys. Required Access Level: ViewSubAccounts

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

api_instance = ElasticEmail::SubAccountsApi.new
opts = {
  limit: 56, # Integer | The maximum number of subaccounts to return.
  offset: 56, # Integer | The number of subaccounts to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Subaccounts
  result = api_instance.subaccounts_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SubAccountsApi->subaccounts_get: #{e}"
end
```

#### Using the subaccounts_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SubaccountDetailsListApi5Envelope>, Integer, Hash)> subaccounts_get_with_http_info(opts)

```ruby
begin
  # List Subaccounts
  data, status_code, headers = api_instance.subaccounts_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SubaccountDetailsListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SubAccountsApi->subaccounts_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** | The maximum number of subaccounts to return. | [optional][default to 50] |
| **offset** | **Integer** | The number of subaccounts to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SubaccountDetailsListApi5Envelope**](SubaccountDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## subaccounts_post

> <SubaccountCreatedApi5Envelope> subaccounts_post(subaccount_to_add, opts)

Add Subaccount

Creates a subaccount and returns its newly created default API key. The key normally expires after 48 hours; the parent account's settings can change that expiry. API v5 does not provide a later key retrieval operation, but legacy API operations may still return the same key. The new API key is limited to access levels held by the calling key. Creation also creates SMTP credentials and requires the caller to hold SendHttp. Required Access Level: ModifySubAccounts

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

api_instance = ElasticEmail::SubAccountsApi.new
subaccount_to_add = ElasticEmail::SubaccountToAdd.new({email: 'email_example', password: 'password_example'}) # SubaccountToAdd | The subaccount to create.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add Subaccount
  result = api_instance.subaccounts_post(subaccount_to_add, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling SubAccountsApi->subaccounts_post: #{e}"
end
```

#### Using the subaccounts_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SubaccountCreatedApi5Envelope>, Integer, Hash)> subaccounts_post_with_http_info(subaccount_to_add, opts)

```ruby
begin
  # Add Subaccount
  data, status_code, headers = api_instance.subaccounts_post_with_http_info(subaccount_to_add, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SubaccountCreatedApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling SubAccountsApi->subaccounts_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **subaccount_to_add** | [**SubaccountToAdd**](SubaccountToAdd.md) | The subaccount to create. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**SubaccountCreatedApi5Envelope**](SubaccountCreatedApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

