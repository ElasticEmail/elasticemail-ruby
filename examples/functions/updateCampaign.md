# Update Campaign

This guide walks you through updating a campaign using the Elastic Email Ruby library.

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

Create an API key with the access level above in your [API settings](https://docs.elasticemail.com/docs/create-api-key) and put it in the `ELASTICEMAIL_API_KEY` environment variable. This prompts for the key without echoing it:

```bash
read -rs ELASTICEMAIL_API_KEY && export ELASTICEMAIL_API_KEY
```

Create a new file `updateCampaign.rb` and open it in your editor.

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

Create an instance of `CampaignsApi`:

```ruby
campaigns = ElasticEmail::CampaignsApi.new
```

Describe the campaign as it should look after the update. Only Active and Paused campaigns can be updated, and the name stays the same:

```ruby
campaign = ElasticEmail::CampaignToSave.new(
  name: 'hello campaign',
  status: ElasticEmail::CampaignStatus::DRAFT,
  content: [
    ElasticEmail::CampaignContent.new(
      from: 'myemail@domain.com',
      reply_to: 'myemail@domain.com',
      subject: 'Hello again',
      template_name: 'hello_template'
    )
  ],
  recipients: ElasticEmail::CampaignRecipients.new(list_names: ['my list name'])
)
```

Call `campaigns_by_campaignname_put` with the current campaign name and print the result:

```ruby
begin
  result = campaigns.campaigns_by_campaignname_put('hello campaign', campaign)
  pp result.data.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## The whole code to copy and paste

```ruby
# Update Campaign
#
# Updates an existing campaign by name.
# Send it right away or later, depending on the status and options you set.
#
# Required API key access level: ModifyCampaigns

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-Auth-Token'] = api_key
end

campaigns = ElasticEmail::CampaignsApi.new

campaign = ElasticEmail::CampaignToSave.new(
  name: 'hello campaign',
  status: ElasticEmail::CampaignStatus::DRAFT,
  content: [
    ElasticEmail::CampaignContent.new(
      from: 'myemail@domain.com',
      reply_to: 'myemail@domain.com',
      subject: 'Hello again',
      template_name: 'hello_template'
    )
  ],
  recipients: ElasticEmail::CampaignRecipients.new(list_names: ['my list name'])
)

begin
  result = campaigns.campaigns_by_campaignname_put('hello campaign', campaign)
  pp result.data.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## Run the code

```bash
ruby updateCampaign.rb
```
