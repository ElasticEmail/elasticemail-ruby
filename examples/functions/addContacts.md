# Add Contacts

This guide walks you through adding contacts to your account using the Elastic Email Ruby library.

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

Create a new file `addContacts.rb` and open it in your editor.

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

List the contacts to add and the names of the lists to add them to:

```ruby
new_contacts = ElasticEmail::ContactsToAdd.new(
  contacts: [
    ElasticEmail::ContactToAdd.new(
      email: 'johnsmith@domain.com',
      status: ElasticEmail::ContactStatus::ACTIVE,
      first_name: 'John',
      last_name: 'Smith'
    )
  ],
  list_names: ['New list']
)
```

Call `contacts_post` and print the result:

```ruby
begin
  result = contacts.contacts_post(new_contacts)
  pp result.data.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## The whole code to copy and paste

```ruby
# Add Contacts
#
# Adds contacts (up to 1000 per request) and puts them on a list.
# Leave out `list_names` to add them to no list.
#
# Required API key access level: ModifyContacts

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-Auth-Token'] = api_key
end

contacts = ElasticEmail::ContactsApi.new

new_contacts = ElasticEmail::ContactsToAdd.new(
  contacts: [
    ElasticEmail::ContactToAdd.new(
      email: 'johnsmith@domain.com',
      status: ElasticEmail::ContactStatus::ACTIVE,
      first_name: 'John',
      last_name: 'Smith'
    )
  ],
  list_names: ['New list']
)

begin
  result = contacts.contacts_post(new_contacts)
  pp result.data.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## Run the code

```bash
ruby addContacts.rb
```
