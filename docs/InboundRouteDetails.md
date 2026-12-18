# ElasticEmail::InboundRouteDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Identifier of the route, a UUID, used in its path. |  |
| **name** | **String** | Name the route is listed under, unique on the account. |  |
| **filter_type** | [**InboundFilterType**](InboundFilterType.md) |  |  |
| **filter** | **String** | Pattern the recipient address or subject is matched against, ignoring case. See FilterType for the patterns. |  |
| **action** | [**InboundAction**](InboundAction.md) |  |  |
| **destination** | **String** | Email address mail is forwarded to (ForwardToEmail) or URL it is posted to (NotifyViaHttp, NotifyViaHttpRaw). Absent for Stop. | [optional] |
| **position** | **Integer** | Where the route runs among the account&#39;s routes, 1 being first. Every route whose filter matches runs, in this order, until a matching Stop route ends the run. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::InboundRouteDetails.new(
  id: null,
  name: null,
  filter_type: null,
  filter: null,
  action: null,
  destination: null,
  position: null
)
```

