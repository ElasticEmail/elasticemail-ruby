# Delete Campaign
#
# Deletes a campaign by name. Emails already being sent are not cancelled.
#
# Required API key access level: ModifyCampaigns

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

campaigns = ElasticEmail::CampaignsApi.new

begin
  campaigns.campaigns_by_name_delete('hello campaign')
  puts 'Campaign deleted.'
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
