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
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end

emails = ElasticEmail::EmailsApi.new

invoice_path = File.join(__dir__, 'invoice.pdf')
abort "Attachment file not found: #{invoice_path}" unless File.exist?(invoice_path)

message = ElasticEmail::EmailTransactionalMessageData.new(
  recipients: ElasticEmail::TransactionalRecipient.new(to: ['johnsmith@domain.com']),
  content: ElasticEmail::EmailContent.new(
    from: 'myemail@domain.com',
    reply_to: 'myemail@domain.com',
    subject: 'Example transactional email with attachment',
    body: [
      ElasticEmail::BodyPart.new(content_type: ElasticEmail::BodyContentType::HTML, content: '<strong>Mail content.</strong>', charset: 'utf-8'),
      ElasticEmail::BodyPart.new(content_type: ElasticEmail::BodyContentType::PLAIN_TEXT, content: 'Mail content.', charset: 'utf-8')
    ],
    attachments: [
      ElasticEmail::MessageAttachment.new(
        binary_content: [File.binread(invoice_path)].pack('m0'),
        name: 'Invoice.pdf',
        content_type: 'application/pdf'
      )
    ]
  )
)

# One key per logical send. Reuse it only to retry this same send.
idempotency_key = SecureRandom.uuid

begin
  result = emails.emails_transactional_post(message, idempotency_key: idempotency_key)
  puts "TransactionID: #{result.transaction_id}, MessageID: #{result.message_id}, Idempotency-Key: #{idempotency_key}"
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
