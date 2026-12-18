# ElasticEmail::ContactChanges

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **first_name** | **String** | The contact&#39;s new first name; an empty value clears it. Leave out to keep it. | [optional] |
| **last_name** | **String** | The contact&#39;s new last name; an empty value clears it. Leave out to keep it. | [optional] |
| **custom_fields** | [**Array&lt;ContactCustomField&gt;**](ContactCustomField.md) | New values for some of the account&#39;s custom contact fields; an empty value clears one. Fields left out keep their values, and fields the account does not have are ignored. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ContactChanges.new(
  first_name: null,
  last_name: null,
  custom_fields: null
)
```

