# Add Template

This guide walks you through creating an email template using the Elastic Email Ruby library.

*Required Access Level: ModifyTemplates*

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

Create a new file `addTemplate.rb` and open it in your editor.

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

Describe the template: name, default subject, body parts and scope:

```ruby
template = ElasticEmail::TemplateToSave.new(
  name: 'My new template',
  subject: 'Default subject',
  body: [
    ElasticEmail::TemplateBodyPart.new(content_type: ElasticEmail::TemplateBodyType::HTML, content: '<p>My template</p>', charset: 'utf-8'),
    ElasticEmail::TemplateBodyPart.new(content_type: ElasticEmail::TemplateBodyType::PLAIN_TEXT, content: 'My template', charset: 'utf-8')
  ],
  template_scope: ElasticEmail::TemplateScope::PERSONAL
)
```

Call `templates_post` and print the saved template:

```ruby
begin
  result = templates.templates_post(template)
  pp result.data.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## The whole code to copy and paste

```ruby
# Add Template
#
# Creates a template with an HTML and a plain-text body.
# TemplateScope is Personal or Global.
#
# Required API key access level: ModifyTemplates

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-Auth-Token'] = api_key
end

templates = ElasticEmail::TemplatesApi.new

template = ElasticEmail::TemplateToSave.new(
  name: 'My new template',
  subject: 'Default subject',
  body: [
    ElasticEmail::TemplateBodyPart.new(content_type: ElasticEmail::TemplateBodyType::HTML, content: '<p>My template</p>', charset: 'utf-8'),
    ElasticEmail::TemplateBodyPart.new(content_type: ElasticEmail::TemplateBodyType::PLAIN_TEXT, content: 'My template', charset: 'utf-8')
  ],
  template_scope: ElasticEmail::TemplateScope::PERSONAL
)

begin
  result = templates.templates_post(template)
  pp result.data.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## Run the code

```bash
ruby addTemplate.rb
```
