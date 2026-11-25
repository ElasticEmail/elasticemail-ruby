# Add Contacts
#
# Adds contacts (up to 1000 per request) and puts them on a list.
# Leave out `listnames` to add them to all contacts only.
#
# Required API key access level: ModifyContacts

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

contacts = ElasticEmail::ContactsApi.new

new_contacts = [
  ElasticEmail::ContactPayload.new(
    email: 'johnsmith@domain.com',
    status: ElasticEmail::ContactStatus::ACTIVE,
    first_name: 'John',
    last_name: 'Smith'
  )
]

begin
  result = contacts.contacts_post(new_contacts, listnames: ['New list'])
  pp result.map(&:to_hash)
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
