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
