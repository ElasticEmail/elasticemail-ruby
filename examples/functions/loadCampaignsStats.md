# Load Campaigns Stats

This guide walks you through loading statistics for your campaigns using the Elastic Email Ruby library.

*Required Access Level: ViewChannels*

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

Create a new file `loadCampaignsStats.rb` and open it in your editor.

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
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end
```

Create an instance of `StatisticsApi`:

```ruby
statistics = ElasticEmail::StatisticsApi.new
```

Call `statistics_campaigns_get` with `limit` and `offset` to page through the results, and print them:

```ruby
begin
  result = statistics.statistics_campaigns_get(limit: 100, offset: 0)
  pp result.map(&:to_hash)
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## The whole code to copy and paste

```ruby
# Load Campaigns Stats
#
# Loads delivery statistics for your campaigns, 100 at a time.
#
# Required API key access level: ViewChannels

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

statistics = ElasticEmail::StatisticsApi.new

begin
  result = statistics.statistics_campaigns_get(limit: 100, offset: 0)
  pp result.map(&:to_hash)
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## Run the code

```bash
ruby loadCampaignsStats.rb
```
