# ElasticEmail::TemplatesApi

All URIs are relative to *https://api.elasticemail.com/v5*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**templates_by_templatename_delete**](TemplatesApi.md#templates_by_templatename_delete) | **DELETE** /templates/{templateName} | Delete Template |
| [**templates_by_templatename_get**](TemplatesApi.md#templates_by_templatename_get) | **GET** /templates/{templateName} | Get Template |
| [**templates_by_templatename_put**](TemplatesApi.md#templates_by_templatename_put) | **PUT** /templates/{templateName} | Update Template |
| [**templates_categories_list_get**](TemplatesApi.md#templates_categories_list_get) | **GET** /templates/categories/list | List Templates by Category |
| [**templates_get**](TemplatesApi.md#templates_get) | **GET** /templates | List Templates |
| [**templates_post**](TemplatesApi.md#templates_post) | **POST** /templates | Add Template |


## templates_by_templatename_delete

> <Api5Envelope> templates_by_templatename_delete(template_name, opts)

Delete Template

Permanently deletes one template that is not used by a campaign that is sending or scheduled, or by an automation that has not been deleted. Required Access Level: ModifyTemplates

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

api_instance = ElasticEmail::TemplatesApi.new
template_name = 'template_name_example' # String | Exact template name.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Delete Template
  result = api_instance.templates_by_templatename_delete(template_name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling TemplatesApi->templates_by_templatename_delete: #{e}"
end
```

#### Using the templates_by_templatename_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Api5Envelope>, Integer, Hash)> templates_by_templatename_delete_with_http_info(template_name, opts)

```ruby
begin
  # Delete Template
  data, status_code, headers = api_instance.templates_by_templatename_delete_with_http_info(template_name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Api5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling TemplatesApi->templates_by_templatename_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **template_name** | **String** | Exact template name. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## templates_by_templatename_get

> <TemplateDetailsApi5Envelope> templates_by_templatename_get(template_name, opts)

Get Template

Returns the complete definition of one template on this account. Required Access Level: ViewTemplates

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

api_instance = ElasticEmail::TemplatesApi.new
template_name = 'template_name_example' # String | Exact template name.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Get Template
  result = api_instance.templates_by_templatename_get(template_name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling TemplatesApi->templates_by_templatename_get: #{e}"
end
```

#### Using the templates_by_templatename_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<TemplateDetailsApi5Envelope>, Integer, Hash)> templates_by_templatename_get_with_http_info(template_name, opts)

```ruby
begin
  # Get Template
  data, status_code, headers = api_instance.templates_by_templatename_get_with_http_info(template_name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <TemplateDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling TemplatesApi->templates_by_templatename_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **template_name** | **String** | Exact template name. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**TemplateDetailsApi5Envelope**](TemplateDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## templates_by_templatename_put

> <TemplateDetailsApi5Envelope> templates_by_templatename_put(template_name, template_to_save, opts)

Update Template

Replaces an existing template. This is a full, destructive replacement: fields left out of the request are cleared. The body Name may change the template name. Required Access Level: ModifyTemplates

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

api_instance = ElasticEmail::TemplatesApi.new
template_name = 'template_name_example' # String | Exact current template name.
template_to_save = ElasticEmail::TemplateToSave.new({name: 'name_example', template_scope: ElasticEmail::TemplateScope::PERSONAL}) # TemplateToSave | Complete replacement definition.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Update Template
  result = api_instance.templates_by_templatename_put(template_name, template_to_save, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling TemplatesApi->templates_by_templatename_put: #{e}"
end
```

#### Using the templates_by_templatename_put_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<TemplateDetailsApi5Envelope>, Integer, Hash)> templates_by_templatename_put_with_http_info(template_name, template_to_save, opts)

```ruby
begin
  # Update Template
  data, status_code, headers = api_instance.templates_by_templatename_put_with_http_info(template_name, template_to_save, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <TemplateDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling TemplatesApi->templates_by_templatename_put_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **template_name** | **String** | Exact current template name. |  |
| **template_to_save** | [**TemplateToSave**](TemplateToSave.md) | Complete replacement definition. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**TemplateDetailsApi5Envelope**](TemplateDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## templates_categories_list_get

> <TemplateCategoryItemListApi5Envelope> templates_categories_list_get(category, opts)

List Templates by Category

Lists account templates, gallery templates and campaign drafts by category. Results are ordered by creation date descending, then account and template identifiers for ties. The combined offset and limit must not exceed 100,000. Gallery and campaign draft entries are summaries and may not be readable through the account template operation. Required Access Level: ViewTemplates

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

api_instance = ElasticEmail::TemplatesApi.new
category = [ElasticEmail::TemplateListCategory::PERSONAL] # Array<TemplateListCategory> | One or more categories to include.
opts = {
  template_types: [ElasticEmail::TemplateType::RAW_HTML], # Array<TemplateType> | Editor types to include. Omit for all supported email template types.
  limit: 56, # Integer | How many templates to return.
  offset: 56, # Integer | How many templates to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Templates by Category
  result = api_instance.templates_categories_list_get(category, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling TemplatesApi->templates_categories_list_get: #{e}"
end
```

#### Using the templates_categories_list_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<TemplateCategoryItemListApi5Envelope>, Integer, Hash)> templates_categories_list_get_with_http_info(category, opts)

```ruby
begin
  # List Templates by Category
  data, status_code, headers = api_instance.templates_categories_list_get_with_http_info(category, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <TemplateCategoryItemListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling TemplatesApi->templates_categories_list_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **category** | [**Array&lt;TemplateListCategory&gt;**](TemplateListCategory.md) | One or more categories to include. |  |
| **template_types** | [**Array&lt;TemplateType&gt;**](TemplateType.md) | Editor types to include. Omit for all supported email template types. | [optional] |
| **limit** | **Integer** | How many templates to return. | [optional][default to 50] |
| **offset** | **Integer** | How many templates to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**TemplateCategoryItemListApi5Envelope**](TemplateCategoryItemListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## templates_get

> <TemplateDetailsListApi5Envelope> templates_get(opts)

List Templates

Returns templates in the requested scopes and optional editor types. Without scopes, returns both Personal and Global templates. The response contains summary data; read one template to receive its body. Required Access Level: ViewTemplates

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

api_instance = ElasticEmail::TemplatesApi.new
opts = {
  scope_type: [ElasticEmail::TemplateScope::PERSONAL], # Array<TemplateScope> | Scopes to include. Omit to include both Personal and Global.
  template_types: [ElasticEmail::TemplateType::RAW_HTML], # Array<TemplateType> | Editor types to include. Omit to include RawHTML, DragDropEditor and TemplateEditor.
  limit: 56, # Integer | How many templates to return.
  offset: 56, # Integer | How many templates to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Templates
  result = api_instance.templates_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling TemplatesApi->templates_get: #{e}"
end
```

#### Using the templates_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<TemplateDetailsListApi5Envelope>, Integer, Hash)> templates_get_with_http_info(opts)

```ruby
begin
  # List Templates
  data, status_code, headers = api_instance.templates_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <TemplateDetailsListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling TemplatesApi->templates_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **scope_type** | [**Array&lt;TemplateScope&gt;**](TemplateScope.md) | Scopes to include. Omit to include both Personal and Global. | [optional] |
| **template_types** | [**Array&lt;TemplateType&gt;**](TemplateType.md) | Editor types to include. Omit to include RawHTML, DragDropEditor and TemplateEditor. | [optional] |
| **limit** | **Integer** | How many templates to return. | [optional][default to 50] |
| **offset** | **Integer** | How many templates to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**TemplateDetailsListApi5Envelope**](TemplateDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## templates_post

> <TemplateDetailsApi5Envelope> templates_post(template_to_save, opts)

Add Template

Creates a new email template and returns its complete definition. Required Access Level: ModifyTemplates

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

api_instance = ElasticEmail::TemplatesApi.new
template_to_save = ElasticEmail::TemplateToSave.new({name: 'name_example', template_scope: ElasticEmail::TemplateScope::PERSONAL}) # TemplateToSave | Template definition to create.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add Template
  result = api_instance.templates_post(template_to_save, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling TemplatesApi->templates_post: #{e}"
end
```

#### Using the templates_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<TemplateDetailsApi5Envelope>, Integer, Hash)> templates_post_with_http_info(template_to_save, opts)

```ruby
begin
  # Add Template
  data, status_code, headers = api_instance.templates_post_with_http_info(template_to_save, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <TemplateDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling TemplatesApi->templates_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **template_to_save** | [**TemplateToSave**](TemplateToSave.md) | Template definition to create. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**TemplateDetailsApi5Envelope**](TemplateDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

