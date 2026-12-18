# ElasticEmail::ListsApi

All URIs are relative to *https://api.elasticemail.com/v5*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**lists_by_listname_contacts_all_post**](ListsApi.md#lists_by_listname_contacts_all_post) | **POST** /lists/{listName}/contacts/all | Add All Contacts to List |
| [**lists_by_listname_contacts_by_rule_post**](ListsApi.md#lists_by_listname_contacts_by_rule_post) | **POST** /lists/{listName}/contacts/by-rule | Add Contacts to List by Rule |
| [**lists_by_listname_contacts_get**](ListsApi.md#lists_by_listname_contacts_get) | **GET** /lists/{listName}/contacts | List Contacts in List |
| [**lists_by_listname_contacts_post**](ListsApi.md#lists_by_listname_contacts_post) | **POST** /lists/{listName}/contacts | Add Contacts to List |
| [**lists_by_listname_contacts_remove_all_post**](ListsApi.md#lists_by_listname_contacts_remove_all_post) | **POST** /lists/{listName}/contacts/remove/all | Remove All Contacts from List |
| [**lists_by_listname_contacts_remove_by_rule_post**](ListsApi.md#lists_by_listname_contacts_remove_by_rule_post) | **POST** /lists/{listName}/contacts/remove/by-rule | Remove Contacts from List by Rule |
| [**lists_by_listname_contacts_remove_post**](ListsApi.md#lists_by_listname_contacts_remove_post) | **POST** /lists/{listName}/contacts/remove | Remove Contacts from List |
| [**lists_by_listname_delete**](ListsApi.md#lists_by_listname_delete) | **DELETE** /lists/{listName} | Delete List |
| [**lists_by_listname_get**](ListsApi.md#lists_by_listname_get) | **GET** /lists/{listName} | Get List |
| [**lists_by_listname_patch**](ListsApi.md#lists_by_listname_patch) | **PATCH** /lists/{listName} | Update List |
| [**lists_get**](ListsApi.md#lists_get) | **GET** /lists | List Lists |
| [**lists_post**](ListsApi.md#lists_post) | **POST** /lists | Add List |


## lists_by_listname_contacts_all_post

> <ListDetailsApi5Envelope> lists_by_listname_contacts_all_post(list_name, opts)

Add All Contacts to List

Adds every contact on the account to the list, in the background. Contacts that join start the list's on-add campaigns and automations. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ListsApi.new
list_name = 'list_name_example' # String | Exact list name.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add All Contacts to List
  result = api_instance.lists_by_listname_contacts_all_post(list_name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_contacts_all_post: #{e}"
end
```

#### Using the lists_by_listname_contacts_all_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListDetailsApi5Envelope>, Integer, Hash)> lists_by_listname_contacts_all_post_with_http_info(list_name, opts)

```ruby
begin
  # Add All Contacts to List
  data, status_code, headers = api_instance.lists_by_listname_contacts_all_post_with_http_info(list_name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_contacts_all_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **list_name** | **String** | Exact list name. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ListDetailsApi5Envelope**](ListDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## lists_by_listname_contacts_by_rule_post

> <ListDetailsApi5Envelope> lists_by_listname_contacts_by_rule_post(list_name, list_contact_rule, opts)

Add Contacts to List by Rule

Adds the contacts that match a rule to the list, in the background. The rule needs at least one complete condition; to add every contact, use the operation for all contacts. Contacts that join start the list's on-add campaigns and automations. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ListsApi.new
list_name = 'list_name_example' # String | Exact list name.
list_contact_rule = ElasticEmail::ListContactRule.new({rule: 'rule_example'}) # ListContactRule | The rule that selects the contacts to add.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add Contacts to List by Rule
  result = api_instance.lists_by_listname_contacts_by_rule_post(list_name, list_contact_rule, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_contacts_by_rule_post: #{e}"
end
```

#### Using the lists_by_listname_contacts_by_rule_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListDetailsApi5Envelope>, Integer, Hash)> lists_by_listname_contacts_by_rule_post_with_http_info(list_name, list_contact_rule, opts)

```ruby
begin
  # Add Contacts to List by Rule
  data, status_code, headers = api_instance.lists_by_listname_contacts_by_rule_post_with_http_info(list_name, list_contact_rule, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_contacts_by_rule_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **list_name** | **String** | Exact list name. |  |
| **list_contact_rule** | [**ListContactRule**](ListContactRule.md) | The rule that selects the contacts to add. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ListDetailsApi5Envelope**](ListDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## lists_by_listname_contacts_get

> <ContactDetailsListApi5Envelope> lists_by_listname_contacts_get(list_name, opts)

List Contacts in List

Returns the list's contacts, newest first. Pages reach 100,000 contacts deep (offset + limit); export the contacts to read further. Required Access Level: ViewContacts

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

api_instance = ElasticEmail::ListsApi.new
list_name = 'list_name_example' # String | Exact list name.
opts = {
  limit: 56, # Integer | How many contacts to return.
  offset: 56, # Integer | How many contacts to skip. offset + limit can be at most 100,000.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Contacts in List
  result = api_instance.lists_by_listname_contacts_get(list_name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_contacts_get: #{e}"
end
```

#### Using the lists_by_listname_contacts_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContactDetailsListApi5Envelope>, Integer, Hash)> lists_by_listname_contacts_get_with_http_info(list_name, opts)

```ruby
begin
  # List Contacts in List
  data, status_code, headers = api_instance.lists_by_listname_contacts_get_with_http_info(list_name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContactDetailsListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_contacts_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **list_name** | **String** | Exact list name. |  |
| **limit** | **Integer** | How many contacts to return. | [optional][default to 50] |
| **offset** | **Integer** | How many contacts to skip. offset + limit can be at most 100,000. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ContactDetailsListApi5Envelope**](ContactDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## lists_by_listname_contacts_post

> <ListContactChangesApi5Envelope> lists_by_listname_contacts_post(list_name, list_contact_emails, opts)

Add Contacts to List

Adds existing contacts to the list by address, up to 1,000, and returns once they are on it. The response says, for each address, whether its contact was added, was already on the list, or does not exist. Contacts that join start the list's on-add campaigns and automations, which run in the background. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ListsApi.new
list_name = 'list_name_example' # String | Exact list name.
list_contact_emails = ElasticEmail::ListContactEmails.new({emails: ["john.doe@sample.com"]}) # ListContactEmails | Addresses of the contacts to add.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add Contacts to List
  result = api_instance.lists_by_listname_contacts_post(list_name, list_contact_emails, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_contacts_post: #{e}"
end
```

#### Using the lists_by_listname_contacts_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListContactChangesApi5Envelope>, Integer, Hash)> lists_by_listname_contacts_post_with_http_info(list_name, list_contact_emails, opts)

```ruby
begin
  # Add Contacts to List
  data, status_code, headers = api_instance.lists_by_listname_contacts_post_with_http_info(list_name, list_contact_emails, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListContactChangesApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_contacts_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **list_name** | **String** | Exact list name. |  |
| **list_contact_emails** | [**ListContactEmails**](ListContactEmails.md) | Addresses of the contacts to add. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ListContactChangesApi5Envelope**](ListContactChangesApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## lists_by_listname_contacts_remove_all_post

> <ListDetailsApi5Envelope> lists_by_listname_contacts_remove_all_post(list_name, opts)

Remove All Contacts from List

Removes every contact from the list, in the background, and keeps the list. The contacts are not deleted. A removed contact comes back only when it is added again. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ListsApi.new
list_name = 'list_name_example' # String | Exact list name.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Remove All Contacts from List
  result = api_instance.lists_by_listname_contacts_remove_all_post(list_name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_contacts_remove_all_post: #{e}"
end
```

#### Using the lists_by_listname_contacts_remove_all_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListDetailsApi5Envelope>, Integer, Hash)> lists_by_listname_contacts_remove_all_post_with_http_info(list_name, opts)

```ruby
begin
  # Remove All Contacts from List
  data, status_code, headers = api_instance.lists_by_listname_contacts_remove_all_post_with_http_info(list_name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_contacts_remove_all_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **list_name** | **String** | Exact list name. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ListDetailsApi5Envelope**](ListDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## lists_by_listname_contacts_remove_by_rule_post

> <ListDetailsApi5Envelope> lists_by_listname_contacts_remove_by_rule_post(list_name, list_contact_rule, opts)

Remove Contacts from List by Rule

Removes the list's contacts that match a rule, in the background. The contacts are not deleted. The rule needs at least one complete condition; to empty the list, use the operation that removes all contacts. A removed contact comes back only when it is added again. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ListsApi.new
list_name = 'list_name_example' # String | Exact list name.
list_contact_rule = ElasticEmail::ListContactRule.new({rule: 'rule_example'}) # ListContactRule | The rule that selects the contacts to remove.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Remove Contacts from List by Rule
  result = api_instance.lists_by_listname_contacts_remove_by_rule_post(list_name, list_contact_rule, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_contacts_remove_by_rule_post: #{e}"
end
```

#### Using the lists_by_listname_contacts_remove_by_rule_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListDetailsApi5Envelope>, Integer, Hash)> lists_by_listname_contacts_remove_by_rule_post_with_http_info(list_name, list_contact_rule, opts)

```ruby
begin
  # Remove Contacts from List by Rule
  data, status_code, headers = api_instance.lists_by_listname_contacts_remove_by_rule_post_with_http_info(list_name, list_contact_rule, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_contacts_remove_by_rule_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **list_name** | **String** | Exact list name. |  |
| **list_contact_rule** | [**ListContactRule**](ListContactRule.md) | The rule that selects the contacts to remove. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ListDetailsApi5Envelope**](ListDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## lists_by_listname_contacts_remove_post

> <ListContactChangesApi5Envelope> lists_by_listname_contacts_remove_post(list_name, list_contact_emails, opts)

Remove Contacts from List

Removes contacts from the list by address, up to 1,000, and returns once they are off it. The contacts are not deleted. The response says, for each address, whether its contact was removed, was not on the list, or does not exist. A removed contact comes back only when it is added again. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ListsApi.new
list_name = 'list_name_example' # String | Exact list name.
list_contact_emails = ElasticEmail::ListContactEmails.new({emails: ["john.doe@sample.com"]}) # ListContactEmails | Addresses of the contacts to remove.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Remove Contacts from List
  result = api_instance.lists_by_listname_contacts_remove_post(list_name, list_contact_emails, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_contacts_remove_post: #{e}"
end
```

#### Using the lists_by_listname_contacts_remove_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListContactChangesApi5Envelope>, Integer, Hash)> lists_by_listname_contacts_remove_post_with_http_info(list_name, list_contact_emails, opts)

```ruby
begin
  # Remove Contacts from List
  data, status_code, headers = api_instance.lists_by_listname_contacts_remove_post_with_http_info(list_name, list_contact_emails, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListContactChangesApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_contacts_remove_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **list_name** | **String** | Exact list name. |  |
| **list_contact_emails** | [**ListContactEmails**](ListContactEmails.md) | Addresses of the contacts to remove. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ListContactChangesApi5Envelope**](ListContactChangesApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## lists_by_listname_delete

> <Api5Envelope> lists_by_listname_delete(list_name, opts)

Delete List

Permanently deletes a list. Its contacts are not deleted. A list that a campaign, segment, sign-up form, landing page or paid product uses is not deleted; the refusal names what uses it. Automations that use the list are marked invalid, so they stop, even when the delete is then refused or fails. An API key without access to automations cannot delete a list that one uses. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ListsApi.new
list_name = 'list_name_example' # String | Exact list name.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Delete List
  result = api_instance.lists_by_listname_delete(list_name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_delete: #{e}"
end
```

#### Using the lists_by_listname_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Api5Envelope>, Integer, Hash)> lists_by_listname_delete_with_http_info(list_name, opts)

```ruby
begin
  # Delete List
  data, status_code, headers = api_instance.lists_by_listname_delete_with_http_info(list_name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Api5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **list_name** | **String** | Exact list name. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## lists_by_listname_get

> <ListDetailsApi5Envelope> lists_by_listname_get(list_name, opts)

Get List

Returns one list. Required Access Level: ViewContacts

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

api_instance = ElasticEmail::ListsApi.new
list_name = 'list_name_example' # String | Exact list name.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Get List
  result = api_instance.lists_by_listname_get(list_name, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_get: #{e}"
end
```

#### Using the lists_by_listname_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListDetailsApi5Envelope>, Integer, Hash)> lists_by_listname_get_with_http_info(list_name, opts)

```ruby
begin
  # Get List
  data, status_code, headers = api_instance.lists_by_listname_get_with_http_info(list_name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **list_name** | **String** | Exact list name. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ListDetailsApi5Envelope**](ListDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## lists_by_listname_patch

> <ListDetailsApi5Envelope> lists_by_listname_patch(list_name, list_changes, opts)

Update List

Renames a list or changes whether its recipients can leave only this list. Only the fields in the body change: a field left out, or sent as null, keeps its current value. Campaigns and automations that use the list follow a rename. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ListsApi.new
list_name = 'list_name_example' # String | Exact current list name.
list_changes = ElasticEmail::ListChanges.new # ListChanges | Values to change.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Update List
  result = api_instance.lists_by_listname_patch(list_name, list_changes, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_patch: #{e}"
end
```

#### Using the lists_by_listname_patch_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListDetailsApi5Envelope>, Integer, Hash)> lists_by_listname_patch_with_http_info(list_name, list_changes, opts)

```ruby
begin
  # Update List
  data, status_code, headers = api_instance.lists_by_listname_patch_with_http_info(list_name, list_changes, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_by_listname_patch_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **list_name** | **String** | Exact current list name. |  |
| **list_changes** | [**ListChanges**](ListChanges.md) | Values to change. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ListDetailsApi5Envelope**](ListDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## lists_get

> <ListDetailsListApi5Envelope> lists_get(opts)

List Lists

Returns the account's lists, oldest first. An account without marketing features lists none. Required Access Level: ViewContacts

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

api_instance = ElasticEmail::ListsApi.new
opts = {
  limit: 56, # Integer | How many lists to return.
  offset: 56, # Integer | How many lists to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Lists
  result = api_instance.lists_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_get: #{e}"
end
```

#### Using the lists_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListDetailsListApi5Envelope>, Integer, Hash)> lists_get_with_http_info(opts)

```ruby
begin
  # List Lists
  data, status_code, headers = api_instance.lists_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListDetailsListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** | How many lists to return. | [optional][default to 50] |
| **offset** | **Integer** | How many lists to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ListDetailsListApi5Envelope**](ListDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## lists_post

> <ListContactChangesApi5Envelope> lists_post(list_to_add, opts)

Add List

Creates a list, empty or with existing contacts given by address. The response says, for each address given, whether its contact was added or the account has no contact with it. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ListsApi.new
list_to_add = ElasticEmail::ListToAdd.new({name: 'name_example'}) # ListToAdd | The list to create.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add List
  result = api_instance.lists_post(list_to_add, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_post: #{e}"
end
```

#### Using the lists_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListContactChangesApi5Envelope>, Integer, Hash)> lists_post_with_http_info(list_to_add, opts)

```ruby
begin
  # Add List
  data, status_code, headers = api_instance.lists_post_with_http_info(list_to_add, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListContactChangesApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ListsApi->lists_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **list_to_add** | [**ListToAdd**](ListToAdd.md) | The list to create. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ListContactChangesApi5Envelope**](ListContactChangesApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

