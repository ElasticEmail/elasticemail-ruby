# Load Campaigns Stats
#
# Loads delivery statistics for your campaigns, 100 at a time.
#
# Required API key access level: ViewChannels

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

statistics = ElasticEmail::StatisticsApi.new

begin
  result = statistics.statistics_campaigns_get(limit: 100, offset: 0)
  pp result.map(&:to_hash)
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
