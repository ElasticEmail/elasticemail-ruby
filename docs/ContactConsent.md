# ElasticEmail::ContactConsent

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **consent_date** | **Time** | When the contact gave consent. | [optional] |
| **consent_ip** | **String** | The IP address the contact gave consent from. | [optional] |
| **consent_tracking** | [**ConsentTracking**](ConsentTracking.md) |  | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ContactConsent.new(
  consent_date: null,
  consent_ip: null,
  consent_tracking: null
)
```

