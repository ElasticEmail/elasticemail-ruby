# Delete Campaign

This guide walks you through deleting a campaign using the Elastic Email Ruby library.

*Required Access Level: ModifyCampaigns*

## What's a campaign?
When you send an email to a group of contacts with Elastic Email, we call that a "campaign".

To send a campaign you need a template (the email body) and contacts (the recipients).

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

Create a new file `deleteCampaign.rb` and open it in your editor.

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

Create an instance of `CampaignsApi`:

```ruby
campaigns = ElasticEmail::CampaignsApi.new
```

Call `campaigns_by_name_delete` with the campaign name:

```ruby
begin
  campaigns.campaigns_by_name_delete('hello campaign')
  puts 'Campaign deleted.'
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## The whole code to copy and paste

```ruby
# Delete Campaign
#
# Deletes a campaign by name. Emails already being sent are not cancelled.
#
# Required API key access level: ModifyCampaigns

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

campaigns = ElasticEmail::CampaignsApi.new

begin
  campaigns.campaigns_by_name_delete('hello campaign')
  puts 'Campaign deleted.'
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## Run the code

```bash
ruby deleteCampaign.rb
```
