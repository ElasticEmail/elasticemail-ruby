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
  config.api_key['X-Auth-Token'] = api_key
end

emails = ElasticEmail::EmailsApi.new

message = ElasticEmail::BulkEmail.new(
  recipients: [
    ElasticEmail::BulkEmailRecipient.new(
      email: 'johnsmith@domain.com',
      fields: [ElasticEmail::EmailMergeField.new(name: 'name', value: 'John')]
    )
  ],
  content: ElasticEmail::EmailContent.new(
    from: 'myemail@domain.com',
    reply_to: 'myemail@domain.com',
    subject: 'Example email',
    body: [
      ElasticEmail::EmailBodyPart.new(content_type: ElasticEmail::EmailBodyType::HTML, content: '<strong>Hi {name}!</strong>', charset: 'utf-8'),
      ElasticEmail::EmailBodyPart.new(content_type: ElasticEmail::EmailBodyType::PLAIN_TEXT, content: 'Hi {name}!', charset: 'utf-8')
    ]
  )
)

# One key per logical send. Reuse it only to retry this same send.
idempotency_key = SecureRandom.uuid

begin
  result = emails.emails_post(message, idempotency_key: idempotency_key)
  puts "TransactionID: #{result.data.transaction_id}, MessageID: #{result.data.message_id}, Idempotency-Key: #{idempotency_key}"
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
