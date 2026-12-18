# Load Statistics
#
# Loads basic delivery statistics for November 2026.
#
# Required API key access level: ViewReports

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-Auth-Token'] = api_key
end

statistics = ElasticEmail::StatisticsApi.new

from = '2026-11-01T00:00:00'
to = '2026-11-30T00:00:00' # optional, defaults to now

begin
  result = statistics.statistics_get(from, to: to)
  puts 'Statistics from 2026-11-01 to 2026-11-30'
  puts "Recipients: #{result.data.recipients}"
  puts "Delivered: #{result.data.delivered}"
  puts "Opened: #{result.data.opened}"
  puts "Clicked: #{result.data.clicked}"
  puts "Bounced: #{result.data.bounced}"
  puts "Unsubscribed: #{result.data.unsubscribed}"
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
