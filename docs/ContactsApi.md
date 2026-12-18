# ElasticEmail::ContactsApi

All URIs are relative to *https://api.elasticemail.com/v5*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**contacts_by_email_delete**](ContactsApi.md#contacts_by_email_delete) | **DELETE** /contacts/{email} | Delete Contact |
| [**contacts_by_email_get**](ContactsApi.md#contacts_by_email_get) | **GET** /contacts/{email} | Get Contact |
| [**contacts_by_email_history_get**](ContactsApi.md#contacts_by_email_history_get) | **GET** /contacts/{email}/history | Load Contact History |
| [**contacts_by_email_patch**](ContactsApi.md#contacts_by_email_patch) | **PATCH** /contacts/{email} | Update Contact |
| [**contacts_delete_by_rule_post**](ContactsApi.md#contacts_delete_by_rule_post) | **POST** /contacts/delete/by-rule | Delete Contacts by Rule |
| [**contacts_delete_post**](ContactsApi.md#contacts_delete_post) | **POST** /contacts/delete | Delete Contacts |
| [**contacts_export_all_post**](ContactsApi.md#contacts_export_all_post) | **POST** /contacts/export/all | Export All Contacts |
| [**contacts_export_by_id_status_get**](ContactsApi.md#contacts_export_by_id_status_get) | **GET** /contacts/export/{id}/status | Get Contact Export Status |
| [**contacts_export_by_rule_post**](ContactsApi.md#contacts_export_by_rule_post) | **POST** /contacts/export/by-rule | Export Contacts by Rule |
| [**contacts_export_post**](ContactsApi.md#contacts_export_post) | **POST** /contacts/export | Export Contacts |
| [**contacts_get**](ContactsApi.md#contacts_get) | **GET** /contacts | List Contacts |
| [**contacts_import_from_url_post**](ContactsApi.md#contacts_import_from_url_post) | **POST** /contacts/import/from-url | Import Contacts from URL |
| [**contacts_import_post**](ContactsApi.md#contacts_import_post) | **POST** /contacts/import | Import Contacts |
| [**contacts_post**](ContactsApi.md#contacts_post) | **POST** /contacts | Add Contacts |


## contacts_by_email_delete

> <ContactDetailsApi5Envelope> contacts_by_email_delete(email, opts)

Delete Contact

Deletes a contact and returns it as it was. The contact leaves its automations, and email still waiting to be sent to it is cancelled. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ContactsApi.new
email = 'email_example' # String | The contact's email address.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Delete Contact
  result = api_instance.contacts_by_email_delete(email, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_by_email_delete: #{e}"
end
```

#### Using the contacts_by_email_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContactDetailsApi5Envelope>, Integer, Hash)> contacts_by_email_delete_with_http_info(email, opts)

```ruby
begin
  # Delete Contact
  data, status_code, headers = api_instance.contacts_by_email_delete_with_http_info(email, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContactDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_by_email_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | The contact&#39;s email address. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ContactDetailsApi5Envelope**](ContactDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## contacts_by_email_get

> <ContactDetailsApi5Envelope> contacts_by_email_get(email, opts)

Get Contact

Returns one contact, with the reasons its status stops marketing or transactional email, if it does. Required Access Level: ViewContacts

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

api_instance = ElasticEmail::ContactsApi.new
email = 'email_example' # String | The contact's email address.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Get Contact
  result = api_instance.contacts_by_email_get(email, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_by_email_get: #{e}"
end
```

#### Using the contacts_by_email_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContactDetailsApi5Envelope>, Integer, Hash)> contacts_by_email_get_with_http_info(email, opts)

```ruby
begin
  # Get Contact
  data, status_code, headers = api_instance.contacts_by_email_get_with_http_info(email, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContactDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_by_email_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | The contact&#39;s email address. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ContactDetailsApi5Envelope**](ContactDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## contacts_by_email_history_get

> <ContactHistoryEventListApi5Envelope> contacts_by_email_history_get(email, opts)

Load Contact History

Returns a contact's history, newest first: opens, clicks, bounces, unsubscribes, status changes and the like. The account keeps it only while its contact history option is on. Required Access Level: ViewContacts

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

api_instance = ElasticEmail::ContactsApi.new
email = 'email_example' # String | The contact's email address.
opts = {
  limit: 56, # Integer | How many events to return.
  offset: 56, # Integer | How many events to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Load Contact History
  result = api_instance.contacts_by_email_history_get(email, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_by_email_history_get: #{e}"
end
```

#### Using the contacts_by_email_history_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContactHistoryEventListApi5Envelope>, Integer, Hash)> contacts_by_email_history_get_with_http_info(email, opts)

```ruby
begin
  # Load Contact History
  data, status_code, headers = api_instance.contacts_by_email_history_get_with_http_info(email, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContactHistoryEventListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_by_email_history_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | The contact&#39;s email address. |  |
| **limit** | **Integer** | How many events to return. | [optional][default to 50] |
| **offset** | **Integer** | How many events to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ContactHistoryEventListApi5Envelope**](ContactHistoryEventListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## contacts_by_email_patch

> <ContactDetailsApi5Envelope> contacts_by_email_patch(email, contact_changes, opts)

Update Contact

Changes a contact's first name, last name or custom field values. Only the fields given change: a field left out keeps its value, and an empty value clears it. Custom fields the account does not have are ignored, and a note names them. The status and consent do not change here. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ContactsApi.new
email = 'email_example' # String | The contact's email address.
contact_changes = ElasticEmail::ContactChanges.new # ContactChanges | The fields to change.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Update Contact
  result = api_instance.contacts_by_email_patch(email, contact_changes, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_by_email_patch: #{e}"
end
```

#### Using the contacts_by_email_patch_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContactDetailsApi5Envelope>, Integer, Hash)> contacts_by_email_patch_with_http_info(email, contact_changes, opts)

```ruby
begin
  # Update Contact
  data, status_code, headers = api_instance.contacts_by_email_patch_with_http_info(email, contact_changes, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContactDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_by_email_patch_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | The contact&#39;s email address. |  |
| **contact_changes** | [**ContactChanges**](ContactChanges.md) | The fields to change. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ContactDetailsApi5Envelope**](ContactDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## contacts_delete_by_rule_post

> <ContactsDeletedApi5Envelope> contacts_delete_by_rule_post(contact_selection_by_rule, opts)

Delete Contacts by Rule

Deletes the contacts that match a rule, and returns how many it deleted. The rule needs at least one complete condition; no operation deletes every contact. Deleted contacts leave their automations, but email already waiting to be sent to them is still sent; delete contacts by address to cancel it. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ContactsApi.new
contact_selection_by_rule = ElasticEmail::ContactSelectionByRule.new({rule: 'rule_example'}) # ContactSelectionByRule | The rule that selects the contacts to delete.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Delete Contacts by Rule
  result = api_instance.contacts_delete_by_rule_post(contact_selection_by_rule, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_delete_by_rule_post: #{e}"
end
```

#### Using the contacts_delete_by_rule_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContactsDeletedApi5Envelope>, Integer, Hash)> contacts_delete_by_rule_post_with_http_info(contact_selection_by_rule, opts)

```ruby
begin
  # Delete Contacts by Rule
  data, status_code, headers = api_instance.contacts_delete_by_rule_post_with_http_info(contact_selection_by_rule, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContactsDeletedApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_delete_by_rule_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **contact_selection_by_rule** | [**ContactSelectionByRule**](ContactSelectionByRule.md) | The rule that selects the contacts to delete. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ContactsDeletedApi5Envelope**](ContactsDeletedApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## contacts_delete_post

> <ContactDeletionsApi5Envelope> contacts_delete_post(contact_selection_by_emails, opts)

Delete Contacts

Deletes contacts by address, up to 1,000. The response says, for each address, whether its contact was deleted or does not exist. Deleted contacts leave their automations. Email still waiting to be sent to every address given is cancelled, whether or not the account has a contact with it. No operation deletes every contact. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ContactsApi.new
contact_selection_by_emails = ElasticEmail::ContactSelectionByEmails.new({emails: ['emails_example']}) # ContactSelectionByEmails | Addresses of the contacts to delete.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Delete Contacts
  result = api_instance.contacts_delete_post(contact_selection_by_emails, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_delete_post: #{e}"
end
```

#### Using the contacts_delete_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContactDeletionsApi5Envelope>, Integer, Hash)> contacts_delete_post_with_http_info(contact_selection_by_emails, opts)

```ruby
begin
  # Delete Contacts
  data, status_code, headers = api_instance.contacts_delete_post_with_http_info(contact_selection_by_emails, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContactDeletionsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_delete_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **contact_selection_by_emails** | [**ContactSelectionByEmails**](ContactSelectionByEmails.md) | Addresses of the contacts to delete. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ContactDeletionsApi5Envelope**](ContactDeletionsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## contacts_export_all_post

> <ContactExportApi5Envelope> contacts_export_all_post(opts)

Export All Contacts

Starts an export of every contact on the account to a file. Poll the export's status until it is Ready, then download the file. Required Access Level: Export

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

api_instance = ElasticEmail::ContactsApi.new
opts = {
  file_format: ElasticEmail::ContactExportFileFormat::CSV, # ContactExportFileFormat | The file's format.
  compression_format: ElasticEmail::ContactExportCompressionFormat::NONE, # ContactExportCompressionFormat | The file's compression.
  file_name: 'file_name_example', # String | The file's name; the format's extension is added when missing. contacts.csv, for example, when left out.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Export All Contacts
  result = api_instance.contacts_export_all_post(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_export_all_post: #{e}"
end
```

#### Using the contacts_export_all_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContactExportApi5Envelope>, Integer, Hash)> contacts_export_all_post_with_http_info(opts)

```ruby
begin
  # Export All Contacts
  data, status_code, headers = api_instance.contacts_export_all_post_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContactExportApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_export_all_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **file_format** | [**ContactExportFileFormat**](.md) | The file&#39;s format. | [optional] |
| **compression_format** | [**ContactExportCompressionFormat**](.md) | The file&#39;s compression. | [optional] |
| **file_name** | **String** | The file&#39;s name; the format&#39;s extension is added when missing. contacts.csv, for example, when left out. | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ContactExportApi5Envelope**](ContactExportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## contacts_export_by_id_status_get

> <ContactExportStatusApi5Envelope> contacts_export_by_id_status_get(id, opts)

Get Contact Export Status

Returns where a contact export is. Its file can be downloaded once it is Ready. Required Access Level: Export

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

api_instance = ElasticEmail::ContactsApi.new
id = '38400000-8cf0-11bd-b23e-10b96e4ef00d' # String | The export's id, as the export operation returned it.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Get Contact Export Status
  result = api_instance.contacts_export_by_id_status_get(id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_export_by_id_status_get: #{e}"
end
```

#### Using the contacts_export_by_id_status_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContactExportStatusApi5Envelope>, Integer, Hash)> contacts_export_by_id_status_get_with_http_info(id, opts)

```ruby
begin
  # Get Contact Export Status
  data, status_code, headers = api_instance.contacts_export_by_id_status_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContactExportStatusApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_export_by_id_status_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The export&#39;s id, as the export operation returned it. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ContactExportStatusApi5Envelope**](ContactExportStatusApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## contacts_export_by_rule_post

> <ContactExportApi5Envelope> contacts_export_by_rule_post(contact_selection_by_rule, opts)

Export Contacts by Rule

Starts an export of the contacts that match a rule to a file. The rule needs at least one complete condition; to export every contact, use the operation for all contacts. Poll the export's status until it is Ready, then download the file. Required Access Level: Export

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

api_instance = ElasticEmail::ContactsApi.new
contact_selection_by_rule = ElasticEmail::ContactSelectionByRule.new({rule: 'rule_example'}) # ContactSelectionByRule | The rule that selects the contacts to export.
opts = {
  file_format: ElasticEmail::ContactExportFileFormat::CSV, # ContactExportFileFormat | The file's format.
  compression_format: ElasticEmail::ContactExportCompressionFormat::NONE, # ContactExportCompressionFormat | The file's compression.
  file_name: 'file_name_example', # String | The file's name; the format's extension is added when missing. contacts.csv, for example, when left out.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Export Contacts by Rule
  result = api_instance.contacts_export_by_rule_post(contact_selection_by_rule, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_export_by_rule_post: #{e}"
end
```

#### Using the contacts_export_by_rule_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContactExportApi5Envelope>, Integer, Hash)> contacts_export_by_rule_post_with_http_info(contact_selection_by_rule, opts)

```ruby
begin
  # Export Contacts by Rule
  data, status_code, headers = api_instance.contacts_export_by_rule_post_with_http_info(contact_selection_by_rule, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContactExportApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_export_by_rule_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **contact_selection_by_rule** | [**ContactSelectionByRule**](ContactSelectionByRule.md) | The rule that selects the contacts to export. |  |
| **file_format** | [**ContactExportFileFormat**](.md) | The file&#39;s format. | [optional] |
| **compression_format** | [**ContactExportCompressionFormat**](.md) | The file&#39;s compression. | [optional] |
| **file_name** | **String** | The file&#39;s name; the format&#39;s extension is added when missing. contacts.csv, for example, when left out. | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ContactExportApi5Envelope**](ContactExportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## contacts_export_post

> <ContactExportApi5Envelope> contacts_export_post(contact_selection_by_emails, opts)

Export Contacts

Starts an export of contacts given by address, up to 1,000, to a file. Poll the export's status until it is Ready, then download the file. Required Access Level: Export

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

api_instance = ElasticEmail::ContactsApi.new
contact_selection_by_emails = ElasticEmail::ContactSelectionByEmails.new({emails: ['emails_example']}) # ContactSelectionByEmails | Addresses of the contacts to export.
opts = {
  file_format: ElasticEmail::ContactExportFileFormat::CSV, # ContactExportFileFormat | The file's format.
  compression_format: ElasticEmail::ContactExportCompressionFormat::NONE, # ContactExportCompressionFormat | The file's compression.
  file_name: 'file_name_example', # String | The file's name; the format's extension is added when missing. contacts.csv, for example, when left out.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Export Contacts
  result = api_instance.contacts_export_post(contact_selection_by_emails, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_export_post: #{e}"
end
```

#### Using the contacts_export_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContactExportApi5Envelope>, Integer, Hash)> contacts_export_post_with_http_info(contact_selection_by_emails, opts)

```ruby
begin
  # Export Contacts
  data, status_code, headers = api_instance.contacts_export_post_with_http_info(contact_selection_by_emails, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContactExportApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_export_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **contact_selection_by_emails** | [**ContactSelectionByEmails**](ContactSelectionByEmails.md) | Addresses of the contacts to export. |  |
| **file_format** | [**ContactExportFileFormat**](.md) | The file&#39;s format. | [optional] |
| **compression_format** | [**ContactExportCompressionFormat**](.md) | The file&#39;s compression. | [optional] |
| **file_name** | **String** | The file&#39;s name; the format&#39;s extension is added when missing. contacts.csv, for example, when left out. | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ContactExportApi5Envelope**](ContactExportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## contacts_get

> <ContactDetailsListApi5Envelope> contacts_get(opts)

List Contacts

Returns the account's contacts, newest first. Each contact says why its status stops marketing or transactional email, if it does. Pages reach 100,000 contacts deep (offset + limit); export the contacts to read further. Required Access Level: ViewContacts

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

api_instance = ElasticEmail::ContactsApi.new
opts = {
  limit: 56, # Integer | How many contacts to return.
  offset: 56, # Integer | How many contacts to skip. offset + limit can be at most 100,000.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Contacts
  result = api_instance.contacts_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_get: #{e}"
end
```

#### Using the contacts_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContactDetailsListApi5Envelope>, Integer, Hash)> contacts_get_with_http_info(opts)

```ruby
begin
  # List Contacts
  data, status_code, headers = api_instance.contacts_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContactDetailsListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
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


## contacts_import_from_url_post

> <ContactImportApi5Envelope> contacts_import_from_url_post(contact_import_from_url, opts)

Import Contacts from URL

Imports contacts from a CSV file, or from a ZIP archive holding one, that the service downloads from a public http or https URL, in the background. The file needs an Email column; its other columns that match contact fields are saved too. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ContactsApi.new
contact_import_from_url = ElasticEmail::ContactImportFromUrl.new({file_url: 'file_url_example'}) # ContactImportFromUrl | Where to download the file from, and the list to add its contacts to.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Import Contacts from URL
  result = api_instance.contacts_import_from_url_post(contact_import_from_url, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_import_from_url_post: #{e}"
end
```

#### Using the contacts_import_from_url_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContactImportApi5Envelope>, Integer, Hash)> contacts_import_from_url_post_with_http_info(contact_import_from_url, opts)

```ruby
begin
  # Import Contacts from URL
  data, status_code, headers = api_instance.contacts_import_from_url_post_with_http_info(contact_import_from_url, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContactImportApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_import_from_url_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **contact_import_from_url** | [**ContactImportFromUrl**](ContactImportFromUrl.md) | Where to download the file from, and the list to add its contacts to. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ContactImportApi5Envelope**](ContactImportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## contacts_import_post

> <ContactImportApi5Envelope> contacts_import_post(body, opts)

Import Contacts

Imports contacts from a CSV file, or from a ZIP archive holding one, sent as the raw request body with its name in Content-Disposition, such as attachment; filename=\"contacts.csv\". The file needs an Email column; its other columns that match contact fields are saved too. The contacts are saved before the response. Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ContactsApi.new
body = File.new('/path/to/some/file') # File | Send the file's raw bytes as the whole body, not JSON or multipart, with the file's own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation's other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. The file to import, sent as the whole body.
opts = {
  content_disposition: 'content_disposition_example', # String | The file's name, as attachment; filename=\"name.ext\" (or filename*= for a non-ASCII name).
  list_name: 'list_name_example', # String | The exact name of an existing list to add the contacts to. Leave out to add them to no list.
  encoding_name: 'encoding_name_example', # String | The file's text encoding, such as utf-8 or iso-8859-1; utf-8 when left out.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Import Contacts
  result = api_instance.contacts_import_post(body, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_import_post: #{e}"
end
```

#### Using the contacts_import_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContactImportApi5Envelope>, Integer, Hash)> contacts_import_post_with_http_info(body, opts)

```ruby
begin
  # Import Contacts
  data, status_code, headers = api_instance.contacts_import_post_with_http_info(body, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContactImportApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_import_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **body** | **File** | Send the file&#39;s raw bytes as the whole body, not JSON or multipart, with the file&#39;s own Content-Type (such as application/pdf, or application/octet-stream) and its name in a Content-Disposition header; give the operation&#39;s other values as query parameters. A file that is itself JSON goes as application/octet-stream, since a JSON body is taken for a mistake, such as base64 in JSON. The file to import, sent as the whole body. |  |
| **content_disposition** | **String** | The file&#39;s name, as attachment; filename&#x3D;\&quot;name.ext\&quot; (or filename*&#x3D; for a non-ASCII name). | [optional] |
| **list_name** | **String** | The exact name of an existing list to add the contacts to. Leave out to add them to no list. | [optional] |
| **encoding_name** | **String** | The file&#39;s text encoding, such as utf-8 or iso-8859-1; utf-8 when left out. | [optional] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ContactImportApi5Envelope**](ContactImportApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/octet-stream
- **Accept**: application/json, application/problem+json


## contacts_post

> <ContactAdditionsApi5Envelope> contacts_post(contacts_to_add, opts)

Add Contacts

Adds up to 1,000 contacts, or updates the account's contacts that already have these addresses, and returns once they are saved. The response gives each contact as stored, and says whether it was created, updated, or kept the status it had: an existing contact's status changes only from Active, Engaged or Transactional to a status that stops some email, and a deleted contact comes back under the same rule. As in v4, an existing contact is replaced with the values given: its names, custom fields and consent that the request leaves out are cleared. To change only some fields of a contact, update it instead. Engaged, Bounced and NotConfirmed are refused for every contact, and so is an address the contact database would take for a stored contact's address with other accents. Custom fields the account does not have are ignored, and a note names them. A custom-field value its field cannot hold (one of the wrong type, or one too long) is refused when one contact is sent; when more are sent it is stored blank, or cut to the field's length, as in v4, and the response gives the contact as stored. Contacts that join a list start its on-add campaigns and automations. On an account that sells paid newsletters, an existing contact left with the status Transactional, Inactive, Unsubscribed or Abuse, given or kept, has its paid subscriptions cancelled. Required Access Level: ModifyContacts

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

api_instance = ElasticEmail::ContactsApi.new
contacts_to_add = ElasticEmail::ContactsToAdd.new({contacts: [ElasticEmail::ContactToAdd.new({email: 'email_example'})]}) # ContactsToAdd | The contacts to add, and the lists to add them to.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add Contacts
  result = api_instance.contacts_post(contacts_to_add, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_post: #{e}"
end
```

#### Using the contacts_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContactAdditionsApi5Envelope>, Integer, Hash)> contacts_post_with_http_info(contacts_to_add, opts)

```ruby
begin
  # Add Contacts
  data, status_code, headers = api_instance.contacts_post_with_http_info(contacts_to_add, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContactAdditionsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling ContactsApi->contacts_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **contacts_to_add** | [**ContactsToAdd**](ContactsToAdd.md) | The contacts to add, and the lists to add them to. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**ContactAdditionsApi5Envelope**](ContactAdditionsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

