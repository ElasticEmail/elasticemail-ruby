# Load Statistics
#
# Loads basic delivery statistics for November 2026.
#
# Required API key access level: ViewReports

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

statistics = ElasticEmail::StatisticsApi.new

from = '2026-11-01T00:00:00'
to = '2026-11-30T00:00:00' # optional, defaults to now

begin
  result = statistics.statistics_get(from, to: to)
  puts 'Statistics from 2026-11-01 to 2026-11-30'
  puts "Recipients: #{result.recipients}"
  puts "Delivered: #{result.delivered}"
  puts "Opened: #{result.opened}"
  puts "Clicked: #{result.clicked}"
  puts "Bounced: #{result.bounced}"
  puts "Unsubscribed: #{result.unsubscribed}"
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
