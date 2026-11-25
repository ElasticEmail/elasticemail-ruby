# Load Statistics
#
# Loads basic delivery statistics for the last 30 days.
#
# Required API key access level: ViewReports

require 'ElasticEmail'
require 'time'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

statistics = ElasticEmail::StatisticsApi.new

to = Time.now.utc
from = to - (30 * 24 * 60 * 60)

begin
  result = statistics.statistics_get(from.iso8601, to: to.iso8601)
  puts "From #{from.iso8601} to #{to.iso8601}"
  pp result.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
