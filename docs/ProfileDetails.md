# ElasticEmail::ProfileDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **tax_code** | **String** | Tax identifier. Can be null when it has not been provided. | [optional] |
| **first_name** | **String** | First name. | [optional] |
| **last_name** | **String** | Last name. | [optional] |
| **company** | **String** | Company name. | [optional] |
| **address1** | **String** | First line of address. | [optional] |
| **address2** | **String** | Second line of address. | [optional] |
| **city** | **String** | City. | [optional] |
| **state** | **String** | State or province. | [optional] |
| **zip** | **String** | Zip/postal code. | [optional] |
| **country_id** | **Integer** | Numeric ID of country. A file with the list of countries is available &lt;a href&#x3D;\&quot;http://api.elasticemail.com/public/countries\&quot;&gt;&lt;b&gt;here&lt;/b&gt;&lt;/a&gt; | [optional] |
| **phone** | **String** | Phone number. Can be null when it has not been provided. | [optional] |
| **email** | **String** | Proper email address. | [optional] |
| **affiliate_link** | **String** | URL for affiliating. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ProfileDetails.new(
  tax_code: null,
  first_name: Fred,
  last_name: Flintstone,
  company: Slate,
  address1: 12 Granite Road,
  address2: Apartment B,
  city: Bedrock,
  state: CA,
  zip: 00000,
  country_id: 12345,
  phone: null,
  email: mail@example.com,
  affiliate_link: http://
)
```

