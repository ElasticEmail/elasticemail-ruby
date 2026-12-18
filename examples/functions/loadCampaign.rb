# Load Campaign
#
# Loads one campaign by name: status, recipients, sender, subject and so on.
#
# Required API key access level: ViewCampaigns

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-Auth-Token'] = api_key
end

campaigns = ElasticEmail::CampaignsApi.new

begin
  result = campaigns.campaigns_by_campaignname_get('hello campaign')
  pp result.data.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
