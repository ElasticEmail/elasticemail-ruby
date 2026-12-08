# ElasticEmail::FeatureDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enable_contact_features** | **Boolean** | True, if you want to use Contact Delivery Tools.  Otherwise, false | [optional] |
| **needs_sms_verification** | **Boolean** |  | [optional] |
| **is_google_account** | **Boolean** |  | [optional] |
| **is_ee_logo_required** | **Boolean** |  | [optional] |
| **is_trusted** | **Boolean** |  | [optional] |
| **disable_global_contacts** | **Boolean** |  | [optional] |
| **untrusted_device_alert_disabled** | **Boolean** |  | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::FeatureDetails.new(
  enable_contact_features: null,
  needs_sms_verification: null,
  is_google_account: null,
  is_ee_logo_required: null,
  is_trusted: null,
  disable_global_contacts: null,
  untrusted_device_alert_disabled: null
)
```

