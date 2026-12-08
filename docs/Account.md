# ElasticEmail::Account

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **identity** | [**IdentityDetails**](IdentityDetails.md) |  | [optional] |
| **profile** | [**ProfileDetails**](ProfileDetails.md) |  | [optional] |
| **branding** | [**BrandingDetails**](BrandingDetails.md) |  | [optional] |
| **usage** | [**UsageDetails**](UsageDetails.md) |  | [optional] |
| **billing** | [**BillingDetails**](BillingDetails.md) |  | [optional] |
| **sending** | [**SendingDetails**](SendingDetails.md) |  | [optional] |
| **features** | [**FeatureDetails**](FeatureDetails.md) |  | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::Account.new(
  identity: null,
  profile: null,
  branding: null,
  usage: null,
  billing: null,
  sending: null,
  features: null
)
```

