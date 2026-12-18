# ElasticEmail::EventHorizon

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **history_complete** | **Boolean** | True when delivery reached a final outcome. False while delivery is pending or when the log partition is no longer retained. |  |
| **detail** | **String** | Why the history is not final yet or why earlier history cannot be returned. | [optional] |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::EventHorizon.new(
  history_complete: null,
  detail: null
)
```

