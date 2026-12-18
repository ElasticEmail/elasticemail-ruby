# ElasticEmail::ChannelStatisticsSummaryListApi5Envelope

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **state** | [**Api5State**](Api5State.md) |  |  |
| **data** | [**Array&lt;ChannelStatisticsSummary&gt;**](ChannelStatisticsSummary.md) |  |  |
| **blockers** | [**Array&lt;Api5Blocker&gt;**](Api5Blocker.md) |  |  |
| **next_steps** | [**Array&lt;Api5NextStep&gt;**](Api5NextStep.md) |  |  |
| **agent_notes** | [**Array&lt;Api5AgentNote&gt;**](Api5AgentNote.md) |  |  |
| **poll** | [**Api5Poll**](Api5Poll.md) |  | [optional] |
| **page** | [**Api5Page**](Api5Page.md) |  | [optional] |
| **locale** | **String** |  |  |
| **meta** | [**Api5Meta**](Api5Meta.md) |  |  |

## Example

```ruby
require 'ElasticEmail'

instance = ElasticEmail::ChannelStatisticsSummaryListApi5Envelope.new(
  state: null,
  data: null,
  blockers: null,
  next_steps: null,
  agent_notes: null,
  poll: null,
  page: null,
  locale: null,
  meta: null
)
```

