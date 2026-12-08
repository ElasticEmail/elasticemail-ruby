# ElasticEmail::BrandingDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **payment_form_url** | **String** | URL form for payments. | [optional] |
| **logo_url** | **String** | URL to your logo image. | [optional] |
| **website** | **String** | HTTP address of your website. | [optional] |
| **add_logo_to_sub_accounts_emails** | **Boolean** |  | [optional] |
| **enable_private_branding** | **Boolean** | True: Turn on or off ability to send mails under your brand. Otherwise, false | [optional] |
| **enable_private_branding_custom_header** | **Boolean** |  | [optional] |
| **support_link** | **String** | Address to your support. | [optional] |
| **private_branding_url** | **String** | Subdomain for your rebranded service | [optional] |
| **private_branding_custom_header** | **String** |  | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::BrandingDetails.new(
  payment_form_url: http://,
  logo_url: http://yourdomain.com/logo.png,
  website: http://example.com,
  add_logo_to_sub_accounts_emails: null,
  enable_private_branding: true,
  enable_private_branding_custom_header: null,
  support_link: http://help.yourdomain.com,
  private_branding_url: mailing.yourdomain.com,
  private_branding_custom_header: null
)
```

