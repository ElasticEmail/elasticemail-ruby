# Send Transactional Emails
#
# Sends a transactional email with an HTML and a plain-text body.
# Up to 50 recipients per request; they see each other.
#
# Required API key access level: SendHttp

require 'ElasticEmail'
require 'securerandom'

api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-Auth-Token'] = api_key
end

# README:BEGIN quickstart
emails = ElasticEmail::EmailsApi.new

message = ElasticEmail::TransactionalEmail.new(
  recipients: ElasticEmail::TransactionalEmailRecipients.new(to: ['johnsmith@domain.com']),
  content: ElasticEmail::EmailContent.new(
    from: 'myemail@domain.com',
    reply_to: 'myemail@domain.com',
    subject: 'Example transactional email',
    body: [
      ElasticEmail::EmailBodyPart.new(content_type: ElasticEmail::EmailBodyType::HTML, content: '<strong>Mail content.</strong>', charset: 'utf-8'),
      ElasticEmail::EmailBodyPart.new(content_type: ElasticEmail::EmailBodyType::PLAIN_TEXT, content: 'Mail content.', charset: 'utf-8')
    ]
  )
)

# One key per logical send. Reuse it only to retry this same send.
idempotency_key = SecureRandom.uuid

begin
  result = emails.emails_transactional_post(message, idempotency_key: idempotency_key)
  puts "Email sent. TransactionID: #{result.data.transaction_id}"
  puts "Idempotency-Key: #{idempotency_key}"
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
# README:END quickstart
