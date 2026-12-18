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
