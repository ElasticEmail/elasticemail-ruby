# ElasticEmail::VerificationFileUpload

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email_count** | **Integer** | Number of unique email addresses in the file. |  |
| **duplicate_email_count** | **Integer** | Number of duplicate address rows ignored by verification. |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::VerificationFileUpload.new(
  email_count: null,
  duplicate_email_count: null
)
```

