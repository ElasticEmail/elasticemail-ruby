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

Create an API key with the access level above in your [API settings](https://docs.elasticemail.com/docs/create-api-key) and put it in the `ELASTICEMAIL_API_KEY` environment variable. This prompts for the key without echoing it:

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
  config.api_key['X-Auth-Token'] = api_key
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

Send every file in the request as a part named `attachments` (by default the client names them `attachments[0]`, `attachments[1]`, ...):

```ruby
ElasticEmail.configure { |config| config.params_encoding = :multi }
```

Describe the message: the recipients, and the content with both an HTML and a plain-text body. The file is not part of the message: it goes as its own part of the same request. The `from` address must be on a domain you [verified in your Elastic Email account](https://docs.elasticemail.com/docs/verify-domain).

```ruby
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
```

Create an idempotency key for this send with `SecureRandom.uuid`. If the request times out and you retry it, pass the same key with the same message: Elastic Email then returns the first result instead of sending the email twice.

```ruby
# One key per logical send. Reuse it only to retry this same send.
idempotency_key = SecureRandom.uuid
```

Call `emails_transactional_with_attachments_post` with the message as JSON, the file and the key, and print the TransactionID next to it:

```ruby
begin
  result = File.open(invoice_path, 'rb') do |invoice|
    emails.emails_transactional_with_attachments_post(message.to_hash.to_json, [invoice], idempotency_key: idempotency_key)
  end
  puts "TransactionID: #{result.data.transaction_id}, MessageID: #{result.data.message_id}, Idempotency-Key: #{idempotency_key}"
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
```

## Run the code

```bash
ruby sendTransactionalEmailsWithAttachment.rb
```
