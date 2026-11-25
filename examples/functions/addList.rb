# Add List
#
# Creates a contact list and adds existing contacts to it by email.
#
# Required API key access level: ModifyContacts

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

lists = ElasticEmail::ListsApi.new

list = ElasticEmail::ListPayload.new(
  list_name: 'Best contacts',
  allow_unsubscribe: true,
  emails: ['johnsmith@domain.com']
)

begin
  result = lists.lists_post(list)
  pp result.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
