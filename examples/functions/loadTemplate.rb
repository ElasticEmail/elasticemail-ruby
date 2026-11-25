# Load Template
#
# Loads one template by name.
#
# Required API key access level: ViewTemplates

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

templates = ElasticEmail::TemplatesApi.new

begin
  result = templates.templates_by_name_get('hello_template')
  pp result.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
