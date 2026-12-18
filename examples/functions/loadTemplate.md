# Load Template

This guide walks you through loading a template using the Elastic Email Ruby library.

*Required Access Level: ViewTemplates*

## What's a template?
A template is a reusable email body (HTML, plain text or both) with a default subject. Campaigns and sends can refer to it by name.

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

Create a new file `loadTemplate.rb` and open it in your editor.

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

Create an instance of `TemplatesApi`:

```ruby
templates = ElasticEmail::TemplatesApi.new
```

Call `templates_by_templatename_get` with the template name and print the result:

```ruby
begin
  result = templates.templates_by_templatename_get('hello_template')
  pp result.data.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## The whole code to copy and paste

```ruby
# Load Template
#
# Loads one template by name.
#
# Required API key access level: ViewTemplates

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-Auth-Token'] = api_key
end

templates = ElasticEmail::TemplatesApi.new

begin
  result = templates.templates_by_templatename_get('hello_template')
  pp result.data.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## Run the code

```bash
ruby loadTemplate.rb
```
