# Load Statistics

This guide walks you through loading basic delivery statistics for a date range using the Elastic Email Ruby library.

*Required Access Level: ViewReports*

## What statistics are returned?
Elastic Email builds delivery reports from your sends: emails sent, delivered, opened, clicked, bounced, unsubscribed and so on.

## Preparation
Install Ruby 2.7 or later.

Install the ElasticEmail gem:

```bash
gem install ElasticEmail
```

Create an API key with the access level above in your [API settings](https://docs.elasticemail.com/docs/create-api-key) and put it in the `ELASTICEMAIL_API_KEY` environment variable. This prompts for the key without echoing it:

```bash
read -rs ELASTICEMAIL_API_KEY && export ELASTICEMAIL_API_KEY
```

Create a new file `loadStatistics.rb` and open it in your editor.

## Let's dig into the code

Load the library:

```ruby
require 'ElasticEmail'
```

Read the API key from the environment and configure the client. The script stops with a clear message if the variable isn't set:

```ruby
api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-Auth-Token'] = api_key
end
```

Create an instance of `StatisticsApi`:

```ruby
statistics = ElasticEmail::StatisticsApi.new
```

Pick the date range. The API expects ISO 8601 dates (`YYYY-MM-DDThh:mm:ss`):

```ruby
from = '2026-11-01T00:00:00'
to = '2026-11-30T00:00:00' # optional, defaults to now
```

Call `statistics_get` and print the main counters:

```ruby
begin
  result = statistics.statistics_get(from, to: to)
  puts 'Statistics from 2026-11-01 to 2026-11-30'
  puts "Recipients: #{result.data.recipients}"
  puts "Delivered: #{result.data.delivered}"
  puts "Opened: #{result.data.opened}"
  puts "Clicked: #{result.data.clicked}"
  puts "Bounced: #{result.data.bounced}"
  puts "Unsubscribed: #{result.data.unsubscribed}"
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## The whole code to copy and paste

```ruby
# Load Statistics
#
# Loads basic delivery statistics for November 2026.
#
# Required API key access level: ViewReports

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-Auth-Token'] = api_key
end

statistics = ElasticEmail::StatisticsApi.new

from = '2026-11-01T00:00:00'
to = '2026-11-30T00:00:00' # optional, defaults to now

begin
  result = statistics.statistics_get(from, to: to)
  puts 'Statistics from 2026-11-01 to 2026-11-30'
  puts "Recipients: #{result.data.recipients}"
  puts "Delivered: #{result.data.delivered}"
  puts "Opened: #{result.data.opened}"
  puts "Clicked: #{result.data.clicked}"
  puts "Bounced: #{result.data.bounced}"
  puts "Unsubscribed: #{result.data.unsubscribed}"
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## Run the code

```bash
ruby loadStatistics.rb
```
