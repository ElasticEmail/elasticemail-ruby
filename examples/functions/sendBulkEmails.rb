# Send Bulk Emails
#
# Sends one bulk job: every recipient gets their own copy,
# with {name} filled in from that recipient's fields.
#
# Required API key access level: SendHttp

require 'ElasticEmail'
require 'securerandom'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

emails = ElasticEmail::EmailsApi.new

message = ElasticEmail::EmailMessageData.new(
  recipients: [
    ElasticEmail::EmailRecipient.new(email: 'johnsmith@domain.com', fields: { 'name' => 'John' })
  ],
  content: ElasticEmail::EmailContent.new(
    from: 'myemail@domain.com',
    reply_to: 'myemail@domain.com',
    subject: 'Example email',
    body: [
      ElasticEmail::BodyPart.new(content_type: ElasticEmail::BodyContentType::HTML, content: '<strong>Hi {name}!</strong>', charset: 'utf-8'),
      ElasticEmail::BodyPart.new(content_type: ElasticEmail::BodyContentType::PLAIN_TEXT, content: 'Hi {name}!', charset: 'utf-8')
    ]
  )
)

# One key per logical send. Reuse it only to retry this same send.
idempotency_key = SecureRandom.uuid

begin
  result = emails.emails_post(message, idempotency_key: idempotency_key)
  puts "TransactionID: #{result.transaction_id}, MessageID: #{result.message_id}, Idempotency-Key: #{idempotency_key}"
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
