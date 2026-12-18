# ElasticEmail::CampaignsApi

All URIs are relative to *https://api.elasticemail.com/v5*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**campaigns_automation_by_automationname_trigger_post**](CampaignsApi.md#campaigns_automation_by_automationname_trigger_post) | **POST** /campaigns/automation/{automationName}/trigger | Trigger Automation for Contact |
| [**campaigns_by_campaignname_delete**](CampaignsApi.md#campaigns_by_campaignname_delete) | **DELETE** /campaigns/{campaignName} | Delete Campaign |
| [**campaigns_by_campaignname_get**](CampaignsApi.md#campaigns_by_campaignname_get) | **GET** /campaigns/{campaignName} | Load Campaign |
| [**campaigns_by_campaignname_pause_put**](CampaignsApi.md#campaigns_by_campaignname_pause_put) | **PUT** /campaigns/{campaignName}/pause | Pause Campaign |
| [**campaigns_by_campaignname_put**](CampaignsApi.md#campaigns_by_campaignname_put) | **PUT** /campaigns/{campaignName} | Update Campaign |
| [**campaigns_get**](CampaignsApi.md#campaigns_get) | **GET** /campaigns | List Campaigns |
| [**campaigns_post**](CampaignsApi.md#campaigns_post) | **POST** /campaigns | Add Campaign |


## campaigns_automation_by_automationname_trigger_post

> <Api5Envelope> campaigns_automation_by_automationname_trigger_post(automation_name, contact_email, opts)

Trigger Automation for Contact

Manually starts an automation for one contact. Required Access Level: ModifyAutomations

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

api_instance = ElasticEmail::CampaignsApi.new
automation_name = 'automation_name_example' # String | Name of the automation to start.
contact_email = 'contact_email_example' # String | Email address of the contact to enter into the automation.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Trigger Automation for Contact
  result = api_instance.campaigns_automation_by_automationname_trigger_post(automation_name, contact_email, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling CampaignsApi->campaigns_automation_by_automationname_trigger_post: #{e}"
end
```

#### Using the campaigns_automation_by_automationname_trigger_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Api5Envelope>, Integer, Hash)> campaigns_automation_by_automationname_trigger_post_with_http_info(automation_name, contact_email, opts)

```ruby
begin
  # Trigger Automation for Contact
  data, status_code, headers = api_instance.campaigns_automation_by_automationname_trigger_post_with_http_info(automation_name, contact_email, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Api5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling CampaignsApi->campaigns_automation_by_automationname_trigger_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **automation_name** | **String** | Name of the automation to start. |  |
| **contact_email** | **String** | Email address of the contact to enter into the automation. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## campaigns_by_campaignname_delete

> <Api5Envelope> campaigns_by_campaignname_delete(campaign_name, opts)

Delete Campaign

Deletes a campaign. It does not cancel email already in progress. Required Access Level: ModifyCampaigns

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

api_instance = ElasticEmail::CampaignsApi.new
campaign_name = 'campaign_name_example' # String | Name of the campaign to delete.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Delete Campaign
  result = api_instance.campaigns_by_campaignname_delete(campaign_name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling CampaignsApi->campaigns_by_campaignname_delete: #{e}"
end
```

#### Using the campaigns_by_campaignname_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Api5Envelope>, Integer, Hash)> campaigns_by_campaignname_delete_with_http_info(campaign_name, opts)

```ruby
begin
  # Delete Campaign
  data, status_code, headers = api_instance.campaigns_by_campaignname_delete_with_http_info(campaign_name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Api5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling CampaignsApi->campaigns_by_campaignname_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **campaign_name** | **String** | Name of the campaign to delete. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## campaigns_by_campaignname_get

> <CampaignDetailsApi5Envelope> campaigns_by_campaignname_get(campaign_name, opts)

Load Campaign

Returns a campaign definition by name. Required Access Level: ViewCampaigns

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

api_instance = ElasticEmail::CampaignsApi.new
campaign_name = 'campaign_name_example' # String | Name of the campaign to return.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Load Campaign
  result = api_instance.campaigns_by_campaignname_get(campaign_name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling CampaignsApi->campaigns_by_campaignname_get: #{e}"
end
```

#### Using the campaigns_by_campaignname_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CampaignDetailsApi5Envelope>, Integer, Hash)> campaigns_by_campaignname_get_with_http_info(campaign_name, opts)

```ruby
begin
  # Load Campaign
  data, status_code, headers = api_instance.campaigns_by_campaignname_get_with_http_info(campaign_name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CampaignDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling CampaignsApi->campaigns_by_campaignname_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **campaign_name** | **String** | Name of the campaign to return. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**CampaignDetailsApi5Envelope**](CampaignDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## campaigns_by_campaignname_pause_put

> <CampaignDetailsApi5Envelope> campaigns_by_campaignname_pause_put(campaign_name, opts)

Pause Campaign

Stops an Active, Processing or Sending campaign. When cancellation changes the campaign, it and its pending content become Cancelled. A future scheduled or recurring campaign remains Active and the response instructs the caller to update it to Paused instead. Required Access Level: ModifyCampaigns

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

api_instance = ElasticEmail::CampaignsApi.new
campaign_name = 'campaign_name_example' # String | Name of the campaign to pause.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Pause Campaign
  result = api_instance.campaigns_by_campaignname_pause_put(campaign_name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling CampaignsApi->campaigns_by_campaignname_pause_put: #{e}"
end
```

#### Using the campaigns_by_campaignname_pause_put_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CampaignDetailsApi5Envelope>, Integer, Hash)> campaigns_by_campaignname_pause_put_with_http_info(campaign_name, opts)

```ruby
begin
  # Pause Campaign
  data, status_code, headers = api_instance.campaigns_by_campaignname_pause_put_with_http_info(campaign_name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CampaignDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling CampaignsApi->campaigns_by_campaignname_pause_put_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **campaign_name** | **String** | Name of the campaign to pause. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**CampaignDetailsApi5Envelope**](CampaignDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## campaigns_by_campaignname_put

> <CampaignDetailsApi5Envelope> campaigns_by_campaignname_put(campaign_name, campaign_to_save, opts)

Update Campaign

Replaces a Draft, Active or Paused campaign's definition. The name in the path identifies it and cannot be changed. Required Access Level: ModifyCampaigns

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

api_instance = ElasticEmail::CampaignsApi.new
campaign_name = 'campaign_name_example' # String | Name of the campaign to replace.
campaign_to_save = ElasticEmail::CampaignToSave.new({status: ElasticEmail::CampaignStatus::DELETED, recipients: ElasticEmail::CampaignRecipients.new, content: [ElasticEmail::CampaignContent.new({from: 'from_example'})]}) # CampaignToSave | Complete replacement definition.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Update Campaign
  result = api_instance.campaigns_by_campaignname_put(campaign_name, campaign_to_save, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling CampaignsApi->campaigns_by_campaignname_put: #{e}"
end
```

#### Using the campaigns_by_campaignname_put_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CampaignDetailsApi5Envelope>, Integer, Hash)> campaigns_by_campaignname_put_with_http_info(campaign_name, campaign_to_save, opts)

```ruby
begin
  # Update Campaign
  data, status_code, headers = api_instance.campaigns_by_campaignname_put_with_http_info(campaign_name, campaign_to_save, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CampaignDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling CampaignsApi->campaigns_by_campaignname_put_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **campaign_name** | **String** | Name of the campaign to replace. |  |
| **campaign_to_save** | [**CampaignToSave**](CampaignToSave.md) | Complete replacement definition. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**CampaignDetailsApi5Envelope**](CampaignDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## campaigns_get

> <CampaignDetailsListApi5Envelope> campaigns_get(opts)

List Campaigns

Returns campaigns matching an optional name fragment. Follow page.next until has_more is false; unlike v4, this endpoint never silently cuts a list at one thousand records. Required Access Level: ViewCampaigns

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

api_instance = ElasticEmail::CampaignsApi.new
opts = {
  search: 'search_example', # String | Optional text fragment matched against campaign names.
  limit: 56, # Integer | How many campaigns to return.
  offset: 56, # Integer | How many campaigns to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Campaigns
  result = api_instance.campaigns_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling CampaignsApi->campaigns_get: #{e}"
end
```

#### Using the campaigns_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CampaignDetailsListApi5Envelope>, Integer, Hash)> campaigns_get_with_http_info(opts)

```ruby
begin
  # List Campaigns
  data, status_code, headers = api_instance.campaigns_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CampaignDetailsListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling CampaignsApi->campaigns_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **search** | **String** | Optional text fragment matched against campaign names. | [optional] |
| **limit** | **Integer** | How many campaigns to return. | [optional][default to 50] |
| **offset** | **Integer** | How many campaigns to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**CampaignDetailsListApi5Envelope**](CampaignDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## campaigns_post

> <CampaignDetailsApi5Envelope> campaigns_post(campaign_to_save, opts)

Add Campaign

Creates a campaign. An Active campaign can begin delivery immediately; create it as Draft or Paused when it needs review first. Required Access Level: ModifyCampaigns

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

api_instance = ElasticEmail::CampaignsApi.new
campaign_to_save = ElasticEmail::CampaignToSave.new({status: ElasticEmail::CampaignStatus::DELETED, recipients: ElasticEmail::CampaignRecipients.new, content: [ElasticEmail::CampaignContent.new({from: 'from_example'})]}) # CampaignToSave | Complete campaign definition.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add Campaign
  result = api_instance.campaigns_post(campaign_to_save, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling CampaignsApi->campaigns_post: #{e}"
end
```

#### Using the campaigns_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CampaignDetailsApi5Envelope>, Integer, Hash)> campaigns_post_with_http_info(campaign_to_save, opts)

```ruby
begin
  # Add Campaign
  data, status_code, headers = api_instance.campaigns_post_with_http_info(campaign_to_save, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CampaignDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling CampaignsApi->campaigns_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **campaign_to_save** | [**CampaignToSave**](CampaignToSave.md) | Complete campaign definition. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**CampaignDetailsApi5Envelope**](CampaignDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

