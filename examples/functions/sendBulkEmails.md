# Send Bulk Emails

This guide walks you through sending a bulk email with merge fields using the Elastic Email Ruby library.

*Required Access Level: SendHttp*

## What's a bulk email?
A bulk send is one job that delivers the same message to many recipients. Each recipient gets their own copy, and `{name}`-style merge fields are filled in from that recipient's `fields`.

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

Create a new file `sendBulkEmails.rb` and open it in your editor.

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

Describe the message: the recipients with their merge fields, and the content with both an HTML and a plain-text body. The `from` address must be on a domain you [verified in your Elastic Email account](https://docs.elasticemail.com/docs/verify-domain).

```ruby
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
```

Create an idempotency key for this send with `SecureRandom.uuid`. If the request times out and you retry it, pass the same key with the same message: Elastic Email then returns the first result instead of sending the email twice.

```ruby
# One key per logical send. Reuse it only to retry this same send.
idempotency_key = SecureRandom.uuid
```

Call `emails_post` with the key and print the TransactionID next to it:

```ruby
begin
  result = emails.emails_post(message, idempotency_key: idempotency_key)
  puts "TransactionID: #{result.data.transaction_id}, MessageID: #{result.data.message_id}, Idempotency-Key: #{idempotency_key}"
rescue ElasticEmail::ApiError => e
  abort "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

## The whole code to copy and paste

```ruby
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
```

## Run the code

```bash
ruby sendBulkEmails.rb
```
