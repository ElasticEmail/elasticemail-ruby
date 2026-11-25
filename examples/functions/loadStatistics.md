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

Create an API key with the access level above in your [API settings](https://help.elasticemail.com/en/articles/4799160-api-settings) and put it in the `ELASTICEMAIL_API_KEY` environment variable. This prompts for the key without echoing it:

```bash
read -rs ELASTICEMAIL_API_KEY && export ELASTICEMAIL_API_KEY
```

Create a new file `loadStatistics.rb` and open it in your editor.

## Let's dig into the code

Load the library and the standard-library modules the script uses:

```ruby
require 'ElasticEmail'
require 'time'
```

Read the API key from the environment and configure the client. The script stops with a clear message if the variable isn't set:

```ruby
api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end
```

Create an instance of `StatisticsApi`:

```ruby
statistics = ElasticEmail::StatisticsApi.new
```

Pick the date range. The API expects ISO 8601 dates (`YYYY-MM-DDThh:mm:ss`), so format the times with `iso8601`. `to` is optional and defaults to now:

```ruby
to = Time.now.utc
from = to - (30 * 24 * 60 * 60)
```

Call `statistics_get` and print the result:

```ruby
begin
  result = statistics.statistics_get(from.iso8601, to: to.iso8601)
  puts "From #{from.iso8601} to #{to.iso8601}"
  pp result.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## The whole code to copy and paste

```ruby
# Load Statistics
#
# Loads basic delivery statistics for the last 30 days.
#
# Required API key access level: ViewReports

require 'ElasticEmail'
require 'time'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

statistics = ElasticEmail::StatisticsApi.new

to = Time.now.utc
from = to - (30 * 24 * 60 * 60)

begin
  result = statistics.statistics_get(from.iso8601, to: to.iso8601)
  puts "From #{from.iso8601} to #{to.iso8601}"
  pp result.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## Run the code

```bash
ruby loadStatistics.rb
```
