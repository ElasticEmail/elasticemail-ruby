# Send Transactional Emails With Attachment

This guide walks you through sending a transactional email with an attachment using the Elastic Email Ruby library.

*Required Access Level: SendHttp*

## What's a transactional email?
A transactional email is sent in response to something a user did: a password reset, a receipt, an account change. One request can have up to 50 recipients, and they see each other.

## Preparation
Install Ruby 2.7 or later.

Install the ElasticEmail gem:

```bash
gem install ElasticEmail
```

Create an API key with the access level above in your [API settings](https://help.elasticemail.com/en/articles/4799160-api-settings) and put it in the `ELASTICEMAIL_API_KEY` environment variable. This prompts for the key without echoing it:

```bash
read -rs ELASTICEMAIL_API_KEY && export ELASTICEMAIL_API_KEY
```

Create a new file `sendTransactionalEmailsWithAttachment.rb` and open it in your editor.

Put the file you want to attach, e.g. `invoice.pdf`, in the same folder as the script.

## Let's dig into the code

Load the library and the standard-library modules the script uses:

```ruby
require 'ElasticEmail'
require 'securerandom'
```

Read the API key from the environment and configure the client. The script stops with a clear message if the variable isn't set:

```ruby
api_key = ENV['ELASTICEMAIL_API_KEY']
abort 'Set the ELASTICEMAIL_API_KEY environment variable to your Elastic Email API key.' if api_key.to_s.empty?

ElasticEmail.configure do |config|
  config.api_key['X-ElasticEmail-ApiKey'] = api_key
end
```

Create an instance of `EmailsApi`:

```ruby
emails = ElasticEmail::EmailsApi.new
```

Read the file to attach. The script stops if it is missing:

```ruby
invoice_path = File.join(__dir__, 'invoice.pdf')
abort "Attachment file not found: #{invoice_path}" unless File.exist?(invoice_path)
```

Describe the message: recipients, content with both an HTML and a plain-text body, and the attachment. Attachment content is Base64; `pack('m0')` encodes it without line breaks. The `from` address must be on a domain you [verified in your Elastic Email account](https://help.elasticemail.com/en/articles/4934400-how-to-verify-your-domain).

```ruby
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
```

Create an idempotency key for this send with `SecureRandom.uuid`. If the request times out and you retry it, pass the same key with the same message: Elastic Email then returns the first result instead of sending the email twice.

```ruby
# One key per logical send. Reuse it only to retry this same send.
idempotency_key = SecureRandom.uuid
```

Call `emails_transactional_post` with the key and print the TransactionID next to it:

```ruby
begin
  result = emails.emails_transactional_post(message, idempotency_key: idempotency_key)
  puts "TransactionID: #{result.transaction_id}, MessageID: #{result.message_id}, Idempotency-Key: #{idempotency_key}"
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## The whole code to copy and paste

```ruby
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
```

## Run the code

```bash
ruby sendTransactionalEmailsWithAttachment.rb
```
