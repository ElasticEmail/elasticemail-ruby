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
