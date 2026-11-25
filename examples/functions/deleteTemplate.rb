# Delete Template
#
# Deletes a template by name.
#
# Required API key access level: ModifyTemplates

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

templates = ElasticEmail::TemplatesApi.new

begin
  templates.templates_by_name_delete('My new template')
  puts 'Template deleted.'
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
