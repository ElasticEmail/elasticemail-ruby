# Export Contacts

This guide walks you through exporting contacts to a downloadable file using the Elastic Email Ruby library.

*Required Access Level: Export*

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

Create a new file `exportContacts.rb` and open it in your editor.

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

Call `contacts_export_all_post` with the file format, compression and file name, and print the result. It holds the link to download the file:

```ruby
begin
  result = contacts.contacts_export_all_post(
    file_format: ElasticEmail::ContactExportFileFormat::CSV,
    compression_format: ElasticEmail::ContactExportCompressionFormat::NONE,
    file_name: 'exported.csv'
  )
  pp result.data.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## The whole code to copy and paste

```ruby
# Export Contacts
#
# Exports contacts to a downloadable file and prints the download link.
# Options: file_format (Csv, Xml, Json), compression_format (None, Zip), file_name.
# To export only some contacts, use contacts_export_post (an array of emails)
# or contacts_export_by_rule_post (a rule, e.g. "Status = Engaged").
#
# Required API key access level: Export

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-Auth-Token'] = api_key
end

contacts = ElasticEmail::ContactsApi.new

begin
  result = contacts.contacts_export_all_post(
    file_format: ElasticEmail::ContactExportFileFormat::CSV,
    compression_format: ElasticEmail::ContactExportCompressionFormat::NONE,
    file_name: 'exported.csv'
  )
  pp result.data.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## Run the code

```bash
ruby exportContacts.rb
```
