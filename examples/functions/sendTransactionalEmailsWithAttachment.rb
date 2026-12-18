# Send Transactional Emails With Attachment
#
# Sends a transactional email with an HTML and a plain-text body
# and attaches invoice.pdf from the script's folder.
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

invoice_path = File.join(__dir__, 'invoice.pdf')
abort "Attachment file not found: #{invoice_path}" unless File.exist?(invoice_path)

ElasticEmail.configure { |config| config.params_encoding = :multi }

message = ElasticEmail::TransactionalEmail.new(
  recipients: ElasticEmail::TransactionalEmailRecipients.new(to: ['johnsmith@domain.com']),
  content: ElasticEmail::EmailContent.new(
    from: 'myemail@domain.com',
    reply_to: 'myemail@domain.com',
    subject: 'Example transactional email with attachment',
    body: [
      ElasticEmail::EmailBodyPart.new(content_type: ElasticEmail::EmailBodyType::HTML, content: '<strong>Mail content.</strong>', charset: 'utf-8'),
      ElasticEmail::EmailBodyPart.new(content_type: ElasticEmail::EmailBodyType::PLAIN_TEXT, content: 'Mail content.', charset: 'utf-8')
    ]
  )
)

# One key per logical send. Reuse it only to retry this same send.
idempotency_key = SecureRandom.uuid

begin
  result = File.open(invoice_path, 'rb') do |invoice|
    emails.emails_transactional_with_attachments_post(message.to_hash.to_json, [invoice], idempotency_key: idempotency_key)
  end
  puts "TransactionID: #{result.data.transaction_id}, MessageID: #{result.data.message_id}, Idempotency-Key: #{idempotency_key}"
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
