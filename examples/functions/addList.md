# Add List

This guide walks you through creating a contact list using the Elastic Email Ruby library.

*Required Access Level: ModifyContacts*

## What's a list?
A list is a named group of contacts. You can send a campaign to one or more lists.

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

Create a new file `addList.rb` and open it in your editor.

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

Create an instance of `ListsApi`:

```ruby
lists = ElasticEmail::ListsApi.new
```

Describe the list. `emails` are existing contacts to put on it:

```ruby
list = ElasticEmail::ListPayload.new(
  list_name: 'Best contacts',
  allow_unsubscribe: true,
  emails: ['johnsmith@domain.com']
)
```

Call `lists_post` and print the new list:

```ruby
begin
  result = lists.lists_post(list)
  pp result.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## The whole code to copy and paste

```ruby
# Add List
#
# Creates a contact list and adds existing contacts to it by email.
#
# Required API key access level: ModifyContacts

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

lists = ElasticEmail::ListsApi.new

list = ElasticEmail::ListPayload.new(
  list_name: 'Best contacts',
  allow_unsubscribe: true,
  emails: ['johnsmith@domain.com']
)

begin
  result = lists.lists_post(list)
  pp result.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## Run the code

```bash
ruby addList.rb
```
