# Delete Contact

This guide walks you through deleting one contact by email address using the Elastic Email Ruby library.

*Required Access Level: ModifyContacts*

## What's a contact?
A contact is a recipient who receives your emails. Contacts can be grouped into lists and segments.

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

Create a new file `deleteContact.rb` and open it in your editor.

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

Create an instance of `ContactsApi`:

```ruby
contacts = ElasticEmail::ContactsApi.new
```

Call `contacts_by_email_delete` with the contact's email address:

```ruby
begin
  contacts.contacts_by_email_delete('johnsmith@domain.com')
  puts 'Contact deleted.'
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## The whole code to copy and paste

```ruby
# Delete Contact
#
# Deletes one contact by email address.
# To delete many contacts in one request, see deleteContacts.rb.
#
# Required API key access level: ModifyContacts

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

contacts = ElasticEmail::ContactsApi.new

begin
  contacts.contacts_by_email_delete('johnsmith@domain.com')
  puts 'Contact deleted.'
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## Run the code

```bash
ruby deleteContact.rb
```
