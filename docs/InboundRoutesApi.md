# ElasticEmail::InboundRoutesApi

All URIs are relative to *https://api.elasticemail.com/v5*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**inboundroutes_by_routeid_delete**](InboundRoutesApi.md#inboundroutes_by_routeid_delete) | **DELETE** /inbound-routes/{routeId} | Delete Inbound Route |
| [**inboundroutes_by_routeid_get**](InboundRoutesApi.md#inboundroutes_by_routeid_get) | **GET** /inbound-routes/{routeId} | Load Inbound Route |
| [**inboundroutes_by_routeid_patch**](InboundRoutesApi.md#inboundroutes_by_routeid_patch) | **PATCH** /inbound-routes/{routeId} | Update Inbound Route |
| [**inboundroutes_get**](InboundRoutesApi.md#inboundroutes_get) | **GET** /inbound-routes | List Inbound Routes |
| [**inboundroutes_order_put**](InboundRoutesApi.md#inboundroutes_order_put) | **PUT** /inbound-routes/order | Change Inbound Route Order |
| [**inboundroutes_post**](InboundRoutesApi.md#inboundroutes_post) | **POST** /inbound-routes | Add Inbound Route |


## inboundroutes_by_routeid_delete

> <Api5Envelope> inboundroutes_by_routeid_delete(route_id, opts)

Delete Inbound Route

Deletes an inbound route. When it was the last EmailAddress route for its domain, Elastic Email stops receiving that domain's mail for the account; the domain's MX record is not changed. Required Access Level: ModifySettings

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

api_instance = ElasticEmail::InboundRoutesApi.new
route_id = 'route_id_example' # String | Identifier of the route (a UUID), as returned when it was added.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Delete Inbound Route
  result = api_instance.inboundroutes_by_routeid_delete(route_id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling InboundRoutesApi->inboundroutes_by_routeid_delete: #{e}"
end
```

#### Using the inboundroutes_by_routeid_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Api5Envelope>, Integer, Hash)> inboundroutes_by_routeid_delete_with_http_info(route_id, opts)

```ruby
begin
  # Delete Inbound Route
  data, status_code, headers = api_instance.inboundroutes_by_routeid_delete_with_http_info(route_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Api5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling InboundRoutesApi->inboundroutes_by_routeid_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **route_id** | **String** | Identifier of the route (a UUID), as returned when it was added. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**Api5Envelope**](Api5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## inboundroutes_by_routeid_get

> <InboundRouteDetailsApi5Envelope> inboundroutes_by_routeid_get(route_id, opts)

Load Inbound Route

Returns an inbound route, and whether anything stops it from receiving mail: its domain's MX record not leading to Elastic Email, no domain receiving mail for a subject route, or an earlier Stop route matching everything it does. The MX record is looked up on every call, so load the route again to see whether a published record took effect. Required Access Level: ViewSettings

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

api_instance = ElasticEmail::InboundRoutesApi.new
route_id = 'route_id_example' # String | Identifier of the route (a UUID), as returned when it was added.
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Load Inbound Route
  result = api_instance.inboundroutes_by_routeid_get(route_id, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling InboundRoutesApi->inboundroutes_by_routeid_get: #{e}"
end
```

#### Using the inboundroutes_by_routeid_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InboundRouteDetailsApi5Envelope>, Integer, Hash)> inboundroutes_by_routeid_get_with_http_info(route_id, opts)

```ruby
begin
  # Load Inbound Route
  data, status_code, headers = api_instance.inboundroutes_by_routeid_get_with_http_info(route_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InboundRouteDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling InboundRoutesApi->inboundroutes_by_routeid_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **route_id** | **String** | Identifier of the route (a UUID), as returned when it was added. |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**InboundRouteDetailsApi5Envelope**](InboundRouteDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## inboundroutes_by_routeid_patch

> <InboundRouteDetailsApi5Envelope> inboundroutes_by_routeid_patch(route_id, inbound_route_changes, opts)

Update Inbound Route

Changes an inbound route. Only the fields in the body change: a field left out, or sent as null, keeps its current value. The changed route is then checked as a whole, as when it is added, so changing the filter type may need a new filter, and changing the action to ForwardToEmail a new destination. Its position does not change; use Change Inbound Route Order for that. Required Access Level: ModifySettings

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

api_instance = ElasticEmail::InboundRoutesApi.new
route_id = 'route_id_example' # String | Identifier of the route (a UUID), as returned when it was added.
inbound_route_changes = ElasticEmail::InboundRouteChanges.new # InboundRouteChanges | Values to change
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Update Inbound Route
  result = api_instance.inboundroutes_by_routeid_patch(route_id, inbound_route_changes, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling InboundRoutesApi->inboundroutes_by_routeid_patch: #{e}"
end
```

#### Using the inboundroutes_by_routeid_patch_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InboundRouteDetailsApi5Envelope>, Integer, Hash)> inboundroutes_by_routeid_patch_with_http_info(route_id, inbound_route_changes, opts)

```ruby
begin
  # Update Inbound Route
  data, status_code, headers = api_instance.inboundroutes_by_routeid_patch_with_http_info(route_id, inbound_route_changes, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InboundRouteDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling InboundRoutesApi->inboundroutes_by_routeid_patch_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **route_id** | **String** | Identifier of the route (a UUID), as returned when it was added. |  |
| **inbound_route_changes** | [**InboundRouteChanges**](InboundRouteChanges.md) | Values to change |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**InboundRouteDetailsApi5Envelope**](InboundRouteDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## inboundroutes_get

> <InboundRouteDetailsListApi5Envelope> inboundroutes_get(opts)

List Inbound Routes

Returns the account's inbound routes in the order they run. For each email, every route whose filter matches runs, first to last, until a matching Stop route ends the run; so a Stop route placed first keeps the routes after it from ever seeing what it matches. Whether anything stops a route from receiving mail is answered for one route at a time. Required Access Level: ViewSettings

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

api_instance = ElasticEmail::InboundRoutesApi.new
opts = {
  limit: 56, # Integer | How many routes to return.
  offset: 56, # Integer | How many routes to skip.
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # List Inbound Routes
  result = api_instance.inboundroutes_get(opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling InboundRoutesApi->inboundroutes_get: #{e}"
end
```

#### Using the inboundroutes_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InboundRouteDetailsListApi5Envelope>, Integer, Hash)> inboundroutes_get_with_http_info(opts)

```ruby
begin
  # List Inbound Routes
  data, status_code, headers = api_instance.inboundroutes_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InboundRouteDetailsListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling InboundRoutesApi->inboundroutes_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** | How many routes to return. | [optional][default to 50] |
| **offset** | **Integer** | How many routes to skip. | [optional][default to 0] |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**InboundRouteDetailsListApi5Envelope**](InboundRouteDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## inboundroutes_order_put

> <InboundRouteDetailsListApi5Envelope> inboundroutes_order_put(inbound_route_order, opts)

Change Inbound Route Order

Sets the order the account's inbound routes run in, and returns them in that order. Send the ids of all the routes, each once, first to run first. For each email, every route whose filter matches runs in this order until a matching Stop route ends the run, so put a Stop route after the routes that should still see what it matches. Required Access Level: ModifySettings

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

api_instance = ElasticEmail::InboundRoutesApi.new
inbound_route_order = ElasticEmail::InboundRouteOrder.new({route_ids: ['route_ids_example']}) # InboundRouteOrder | The new order
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Change Inbound Route Order
  result = api_instance.inboundroutes_order_put(inbound_route_order, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling InboundRoutesApi->inboundroutes_order_put: #{e}"
end
```

#### Using the inboundroutes_order_put_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InboundRouteDetailsListApi5Envelope>, Integer, Hash)> inboundroutes_order_put_with_http_info(inbound_route_order, opts)

```ruby
begin
  # Change Inbound Route Order
  data, status_code, headers = api_instance.inboundroutes_order_put_with_http_info(inbound_route_order, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InboundRouteDetailsListApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling InboundRoutesApi->inboundroutes_order_put_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **inbound_route_order** | [**InboundRouteOrder**](InboundRouteOrder.md) | The new order |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**InboundRouteDetailsListApi5Envelope**](InboundRouteDetailsListApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## inboundroutes_post

> <InboundRouteDetailsApi5Envelope> inboundroutes_post(inbound_route_to_add, opts)

Add Inbound Route

Adds an inbound route, which runs after the account's existing routes. An EmailAddress route's domain must be one of the account's domains, and starts receiving mail once its MX record leads to Elastic Email; the response says when it does not yet, with the record to publish, and how to send a test email through the route. An account has at most 25 routes, with unique names. Required Access Level: ModifySettings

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

api_instance = ElasticEmail::InboundRoutesApi.new
inbound_route_to_add = ElasticEmail::InboundRouteToAdd.new({name: 'name_example', filter_type: ElasticEmail::InboundFilterType::EMAIL_ADDRESS, filter: 'filter_example', action: ElasticEmail::InboundAction::FORWARD_TO_EMAIL}) # InboundRouteToAdd | Route to add
opts = {
  x_elastic_email_impersonate_as: 'x_elastic_email_impersonate_as_example' # String | Email of a sub-account of the API key's account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key's own account.
}

begin
  # Add Inbound Route
  result = api_instance.inboundroutes_post(inbound_route_to_add, opts)
  p result
rescue ElasticEmail::ApiError => e
  puts "Error when calling InboundRoutesApi->inboundroutes_post: #{e}"
end
```

#### Using the inboundroutes_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InboundRouteDetailsApi5Envelope>, Integer, Hash)> inboundroutes_post_with_http_info(inbound_route_to_add, opts)

```ruby
begin
  # Add Inbound Route
  data, status_code, headers = api_instance.inboundroutes_post_with_http_info(inbound_route_to_add, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InboundRouteDetailsApi5Envelope>
rescue ElasticEmail::ApiError => e
  puts "Error when calling InboundRoutesApi->inboundroutes_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **inbound_route_to_add** | [**InboundRouteToAdd**](InboundRouteToAdd.md) | Route to add |  |
| **x_elastic_email_impersonate_as** | **String** | Email of a sub-account of the API key&#39;s account. The call then acts on that sub-account, as if made with its own key: for example, an email is sent from the sub-account. Leave it out to act on the key&#39;s own account. | [optional] |

### Return type

[**InboundRouteDetailsApi5Envelope**](InboundRouteDetailsApi5Envelope.md)

### Authorization

[apikey](../README.md#apikey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

