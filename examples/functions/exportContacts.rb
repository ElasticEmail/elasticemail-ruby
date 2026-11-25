# Export Contacts
#
# Exports contacts to a downloadable file and prints the download link.
# Options: file_format (Csv, Xml, Json), compression_format (None, Zip), file_name,
# and either emails (an array of addresses) or rule (e.g. "Status = Engaged") to pick contacts.
#
# Required API key access level: Export

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

contacts = ElasticEmail::ContactsApi.new

begin
  result = contacts.contacts_export_post(
    file_format: ElasticEmail::ExportFileFormats::CSV,
    compression_format: ElasticEmail::CompressionFormat::NONE,
    file_name: 'exported.csv'
  )
  pp result.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
