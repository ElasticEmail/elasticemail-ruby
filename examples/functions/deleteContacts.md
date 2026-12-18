# Delete Contacts

This guide walks you through deleting several contacts in one request using the Elastic Email Ruby library.

*Required Access Level: ModifyContacts*

## What's a contact?
A contact is a recipient who receives your emails. Contacts can be grouped into lists and segments.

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

Create a new file `deleteContacts.rb` and open it in your editor.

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

Create an instance of `ContactsApi`:

```ruby
contacts = ElasticEmail::ContactsApi.new
```

List the email addresses of the contacts to delete:

```ruby
payload = ElasticEmail::ContactSelectionByEmails.new(emails: ['johnsmith@domain.com'])
```

Call `contacts_delete_post`:

```ruby
begin
  contacts.contacts_delete_post(payload)
  puts 'Contacts deleted.'
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## The whole code to copy and paste

```ruby
# Delete Contacts
#
# Deletes contacts in bulk, up to 1000 email addresses per request.
# To delete the contacts a rule selects, use contacts_delete_by_rule_post.
#
# Required API key access level: ModifyContacts

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-Auth-Token'] = api_key
end

contacts = ElasticEmail::ContactsApi.new

payload = ElasticEmail::ContactSelectionByEmails.new(emails: ['johnsmith@domain.com'])

begin
  contacts.contacts_delete_post(payload)
  puts 'Contacts deleted.'
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## Run the code

```bash
ruby deleteContacts.rb
```
