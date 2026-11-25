# Delete Contacts
#
# Deletes contacts in bulk.
# Pass either a list of emails or a rule, not both.
#
# Required API key access level: ModifyContacts

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

contacts = ElasticEmail::ContactsApi.new

payload = ElasticEmail::EmailsPayload.new(emails: ['johnsmith@domain.com'])

begin
  contacts.contacts_delete_post(payload)
  puts 'Contacts deleted.'
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
