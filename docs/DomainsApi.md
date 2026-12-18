# ElasticEmail::DomainsApi

All URIs are relative to *https://api.elasticemail.com/v5*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**domains_by_domain_delete**](DomainsApi.md#domains_by_domain_delete) | **DELETE** /domains/{domain} | Delete Domain |
| [**domains_by_domain_dkim_post**](DomainsApi.md#domains_by_domain_dkim_post) | **POST** /domains/{domain}/dkim | Generate DKIM Keys |
| [**domains_by_domain_get**](DomainsApi.md#domains_by_domain_get) | **GET** /domains/{domain} | Load Domain |
| [**domains_by_domain_put**](DomainsApi.md#domains_by_domain_put) | **PUT** /domains/{domain} | Update Domain |
| [**domains_by_domain_restricted_get**](DomainsApi.md#domains_by_domain_restricted_get) | **GET** /domains/{domain}/restricted | Check Domain Restriction |
| [**domains_by_domain_verification_put**](DomainsApi.md#domains_by_domain_verification_put) | **PUT** /domains/{domain}/verification | Verify Domain |
| [**domains_by_email_default_patch**](DomainsApi.md#domains_by_email_default_patch) | **PATCH** /domains/{email}/default | Set Default Sender |
| [**domains_get**](DomainsApi.md#domains_get) | **GET** /domains | List Domains |
| [**domains_post**](DomainsApi.md#domains_post) | **POST** /domains | Add Domain |


## domains_by_domain_delete

> <DomainDetailsApi5Envelope> domains_by_domain_delete(domain, opts)

Delete Domain

Removes the domain from the account, along with any tracking certificate it holds. Required Access Level: ModifySettings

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

api_instance = ElasticEmail::DomainsApi.new
domain = 'domain_example' # String | Domain name, e.g. example.com
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Delete Domain
  result = api_instance.domains_by_domain_delete(domain, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_by_domain_delete: #{e}"
end
```

#### Using the domains_by_domain_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DomainDetailsApi5Envelope>, Integer, Hash)> domains_by_domain_delete_with_http_info(domain, opts)

```ruby
begin
  # Delete Domain
  data, status_code, headers = api_instance.domains_by_domain_delete_with_http_info(domain, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DomainDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_by_domain_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domain** | **String** | Domain name, e.g. example.com |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## domains_by_domain_dkim_post

> <DomainDkimRecordApi5Envelope> domains_by_domain_dkim_post(domain, opts)

Generate DKIM Keys

Generates a DKIM key pair for the domain and returns the record to publish. A domain added without one needs this before it can be DKIM signed. Required Access Level: ModifySettings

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

api_instance = ElasticEmail::DomainsApi.new
domain = 'domain_example' # String | Domain name, e.g. example.com
opts = {
  selector: 'selector_example', # String | DKIM selector the record is published under. Defaults to \"api\".
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Generate DKIM Keys
  result = api_instance.domains_by_domain_dkim_post(domain, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_by_domain_dkim_post: #{e}"
end
```

#### Using the domains_by_domain_dkim_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DomainDkimRecordApi5Envelope>, Integer, Hash)> domains_by_domain_dkim_post_with_http_info(domain, opts)

```ruby
begin
  # Generate DKIM Keys
  data, status_code, headers = api_instance.domains_by_domain_dkim_post_with_http_info(domain, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DomainDkimRecordApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_by_domain_dkim_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domain** | **String** | Domain name, e.g. example.com |  |
| **selector** | **String** | DKIM selector the record is published under. Defaults to \&quot;api\&quot;. | [optional][default to &#39;api&#39;] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**DomainDkimRecordApi5Envelope**](DomainDkimRecordApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## domains_by_domain_get

> <DomainDetailsApi5Envelope> domains_by_domain_get(domain, opts)

Load Domain

Returns a domain configured for the account, including which DNS records still need fixing. Required Access Level: ViewSettings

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

api_instance = ElasticEmail::DomainsApi.new
domain = 'domain_example' # String | Domain name, e.g. example.com
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Load Domain
  result = api_instance.domains_by_domain_get(domain, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_by_domain_get: #{e}"
end
```

#### Using the domains_by_domain_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DomainDetailsApi5Envelope>, Integer, Hash)> domains_by_domain_get_with_http_info(domain, opts)

```ruby
begin
  # Load Domain
  data, status_code, headers = api_instance.domains_by_domain_get_with_http_info(domain, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DomainDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_by_domain_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domain** | **String** | Domain name, e.g. example.com |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## domains_by_domain_put

> <DomainDetailsApi5Envelope> domains_by_domain_put(domain, domain_to_update, opts)

Update Domain

Updates the domain's bounce handling and tracking certificate. Required Access Level: ModifySettings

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

api_instance = ElasticEmail::DomainsApi.new
domain = 'domain_example' # String | Domain name, e.g. example.com
domain_to_update = ElasticEmail::DomainToUpdate.new # DomainToUpdate | Values to apply
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Update Domain
  result = api_instance.domains_by_domain_put(domain, domain_to_update, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_by_domain_put: #{e}"
end
```

#### Using the domains_by_domain_put_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DomainDetailsApi5Envelope>, Integer, Hash)> domains_by_domain_put_with_http_info(domain, domain_to_update, opts)

```ruby
begin
  # Update Domain
  data, status_code, headers = api_instance.domains_by_domain_put_with_http_info(domain, domain_to_update, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DomainDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_by_domain_put_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domain** | **String** | Domain name, e.g. example.com |  |
| **domain_to_update** | [**DomainToUpdate**](DomainToUpdate.md) | Values to apply |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## domains_by_domain_restricted_get

> <DomainRestrictionApi5Envelope> domains_by_domain_restricted_get(domain, opts)

Check Domain Restriction

Says whether a domain may be used as a sending domain at all, before trying to add it. Free providers such as gmail.com are restricted. Required Access Level: ViewSettings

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

api_instance = ElasticEmail::DomainsApi.new
domain = 'domain_example' # String | Domain name, e.g. example.com
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Check Domain Restriction
  result = api_instance.domains_by_domain_restricted_get(domain, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_by_domain_restricted_get: #{e}"
end
```

#### Using the domains_by_domain_restricted_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DomainRestrictionApi5Envelope>, Integer, Hash)> domains_by_domain_restricted_get_with_http_info(domain, opts)

```ruby
begin
  # Check Domain Restriction
  data, status_code, headers = api_instance.domains_by_domain_restricted_get_with_http_info(domain, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DomainRestrictionApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_by_domain_restricted_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domain** | **String** | Domain name, e.g. example.com |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**DomainRestrictionApi5Envelope**](DomainRestrictionApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## domains_by_domain_verification_put

> <DomainDetailsApi5Envelope> domains_by_domain_verification_put(domain, opts)

Verify Domain

Re-checks the domain's DNS records and returns what is still missing. Call it after publishing the records; verification is not automatic. Required Access Level: ModifySettings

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

api_instance = ElasticEmail::DomainsApi.new
domain = 'domain_example' # String | Domain name, e.g. example.com
opts = {
  tracking_type: ElasticEmail::DomainTrackingType::NONE, # DomainTrackingType | Tracking set-up to verify against
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Verify Domain
  result = api_instance.domains_by_domain_verification_put(domain, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_by_domain_verification_put: #{e}"
end
```

#### Using the domains_by_domain_verification_put_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DomainDetailsApi5Envelope>, Integer, Hash)> domains_by_domain_verification_put_with_http_info(domain, opts)

```ruby
begin
  # Verify Domain
  data, status_code, headers = api_instance.domains_by_domain_verification_put_with_http_info(domain, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DomainDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_by_domain_verification_put_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domain** | **String** | Domain name, e.g. example.com |  |
| **tracking_type** | [**DomainTrackingType**](.md) | Tracking set-up to verify against | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## domains_by_email_default_patch

> <DomainDetailsApi5Envelope> domains_by_email_default_patch(email, opts)

Set Default Sender

Makes this address the account's default sender. Its domain must already be verified on the account. Required Access Level: ModifySettings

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

api_instance = ElasticEmail::DomainsApi.new
email = 'email_example' # String | Address to send from by default, e.g. mail@example.com
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Set Default Sender
  result = api_instance.domains_by_email_default_patch(email, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_by_email_default_patch: #{e}"
end
```

#### Using the domains_by_email_default_patch_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DomainDetailsApi5Envelope>, Integer, Hash)> domains_by_email_default_patch_with_http_info(email, opts)

```ruby
begin
  # Set Default Sender
  data, status_code, headers = api_instance.domains_by_email_default_patch_with_http_info(email, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DomainDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_by_email_default_patch_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | Address to send from by default, e.g. mail@example.com |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## domains_get

> <DomainDetailsListApi5Envelope> domains_get(opts)

List Domains

Returns every domain configured for the account, each with the state of its DNS records. Required Access Level: ViewSettings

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

api_instance = ElasticEmail::DomainsApi.new
opts = {
  limit: 56, # Integer | How many domains to return.
  offset: 56, # Integer | How many domains to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Domains
  result = api_instance.domains_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_get: #{e}"
end
```

#### Using the domains_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DomainDetailsListApi5Envelope>, Integer, Hash)> domains_get_with_http_info(opts)

```ruby
begin
  # List Domains
  data, status_code, headers = api_instance.domains_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DomainDetailsListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** | How many domains to return. | [optional][default to 50] |
| **offset** | **Integer** | How many domains to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**DomainDetailsListApi5Envelope**](DomainDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## domains_post

> <DomainDetailsApi5Envelope> domains_post(domain_to_add, opts)

Add Domain

Adds a sending domain to the account. The domain cannot send until its DNS records are published and verified, which the response's blockers and next steps describe. Required Access Level: ModifySettings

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

api_instance = ElasticEmail::DomainsApi.new
domain_to_add = ElasticEmail::DomainToAdd.new({name: 'name_example'}) # DomainToAdd | Domain to add
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add Domain
  result = api_instance.domains_post(domain_to_add, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_post: #{e}"
end
```

#### Using the domains_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DomainDetailsApi5Envelope>, Integer, Hash)> domains_post_with_http_info(domain_to_add, opts)

```ruby
begin
  # Add Domain
  data, status_code, headers = api_instance.domains_post_with_http_info(domain_to_add, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DomainDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling DomainsApi->domains_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domain_to_add** | [**DomainToAdd**](DomainToAdd.md) | Domain to add |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**DomainDetailsApi5Envelope**](DomainDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

