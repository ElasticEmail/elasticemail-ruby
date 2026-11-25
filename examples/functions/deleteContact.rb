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
