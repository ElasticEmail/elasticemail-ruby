# Add Template
#
# Creates a template with an HTML and a plain-text body.
# TemplateScope is Personal or Global.
#
# Required API key access level: ModifyTemplates

require 'ElasticEmail'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

templates = ElasticEmail::TemplatesApi.new

template = ElasticEmail::TemplatePayload.new(
  name: 'My new template',
  subject: 'Default subject',
  body: [
    ElasticEmail::BodyPart.new(content_type: ElasticEmail::BodyContentType::HTML, content: '<p>My template</p>', charset: 'utf-8'),
    ElasticEmail::BodyPart.new(content_type: ElasticEmail::BodyContentType::PLAIN_TEXT, content: 'My template', charset: 'utf-8')
  ],
  template_scope: ElasticEmail::TemplateScope::PERSONAL
)

begin
  result = templates.templates_post(template)
  pp result.to_hash
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
