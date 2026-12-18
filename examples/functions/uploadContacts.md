# Upload Contacts

This guide walks you through importing contacts from a CSV file using the Elastic Email Ruby library.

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

Create a new file `uploadContacts.rb` and open it in your editor.

Create a `files/contacts.csv` file next to the script. The only required column is `Email`:

```csv
Email
john@domain.com
```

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

Read the CSV file and call `contacts_import_post` with its file name and the list to add the contacts to:

```ruby
begin
  csv = File.binread(File.join(__dir__, 'files', 'contacts.csv'))
  contacts.contacts_import_post(
    csv,
    content_disposition: 'attachment; filename=contacts.csv',
    list_name: 'example list',
    encoding_name: 'utf-8'
  )
  puts 'Contacts uploaded.'
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## The whole code to copy and paste

```ruby
# Upload Contacts
#
# Imports contacts from files/contacts.csv into a list.
# Required CSV column: Email. Suggested: AllowUnsubscribe, Status, ConsentDate, ConsentIP, ConsentTracking.
#
# Required API key access level: ModifyContacts

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-Auth-Token'] = api_key
end

contacts = ElasticEmail::ContactsApi.new

begin
  csv = File.binread(File.join(__dir__, 'files', 'contacts.csv'))
  contacts.contacts_import_post(
    csv,
    content_disposition: 'attachment; filename=contacts.csv',
    list_name: 'example list',
    encoding_name: 'utf-8'
  )
  puts 'Contacts uploaded.'
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## Run the code

```bash
ruby uploadContacts.rb
```
