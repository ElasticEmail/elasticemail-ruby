<!-- BEGIN GENERATED:logo -->
<div align="center">

<img src=".github/ee-logo.png" alt="Elastic Email" width="96" />
<!-- END GENERATED:logo -->

# Elastic Email Ruby SDK

<!-- BEGIN GENERATED:header -->
The official Ruby client library for the [Elastic Email](https://elasticemail.com) REST API v5.

[![RubyGems](https://img.shields.io/gem/v/ElasticEmail?logo=rubygems&logoColor=white&label=RubyGems&color=E9573F)](https://rubygems.org/gems/ElasticEmail)
[![RubyGems downloads](https://img.shields.io/gem/dt/ElasticEmail?logo=rubygems&logoColor=white&label=downloads&color=E9573F)](https://rubygems.org/gems/ElasticEmail)
[![Ruby](https://img.shields.io/badge/Ruby-2.7%2B-CC342D?logo=ruby&logoColor=white)](https://www.ruby-lang.org/en/downloads/branches/)
[![API](https://img.shields.io/badge/API-v5-0A7BBB)](https://docs.elasticemail.com/docs/api-reference/v5)
[![OpenAPI Generator](https://img.shields.io/badge/generated%20by-OpenAPI%20Generator-6BA539?logo=openapiinitiative&logoColor=white)](https://openapi-generator.tech)
[![MCP](https://img.shields.io/badge/MCP-compatible-5A45FF)](#use-with-ai-agents)
[![License: MIT](https://img.shields.io/github/license/ElasticEmail/elasticemail-ruby?color=yellow)](LICENSE)

[![Latest release](https://img.shields.io/github/v/release/ElasticEmail/elasticemail-ruby?logo=github&label=release)](https://github.com/ElasticEmail/elasticemail-ruby/releases)
[![Last commit](https://img.shields.io/github/last-commit/ElasticEmail/elasticemail-ruby?logo=github)](https://github.com/ElasticEmail/elasticemail-ruby/commits/master)
[![Open issues](https://img.shields.io/github/issues/ElasticEmail/elasticemail-ruby?logo=github)](https://github.com/ElasticEmail/elasticemail-ruby/issues)
[![GitHub stars](https://img.shields.io/github/stars/ElasticEmail/elasticemail-ruby?style=flat&logo=github)](https://github.com/ElasticEmail/elasticemail-ruby/stargazers)

[What it does](#what-it-does) •
[Installation](#installation) •
[Quick start](#quick-start) •
[Examples](#more-examples) •
[API reference](#api-reference) •
[Models](#models) •
[Contributing](#contributing)

</div>

---
<!-- END GENERATED:header -->

<p align="center">
  <img src=".github/quickstart.gif" alt="Sending a transactional email and loading delivery statistics with the Elastic Email Ruby SDK" width="820" />
</p>

## What it does

Elastic Email sends email for businesses: the receipts, password resets and other messages an app sends one at a time, and the newsletters and campaigns that go out to a whole contact list.

This library lets your own software use Elastic Email without anyone opening the Elastic Email app. It could send an order confirmation the moment someone buys, add every new sign-up to a mailing list, pause a campaign when a product sells out, or put last week's open and click numbers on your company dashboard.

You'll need an Elastic Email account with an API key, and someone comfortable writing Ruby. If you'd rather have an AI assistant such as Claude do this work, see [Use with AI agents](#use-with-ai-agents). That route needs no programming.

## What you can do

You can send one email or thousands, with your own content or a saved template, and attach files. Every send gets a transaction ID that you can use later to see what happened to it.

Contacts can be added, updated, imported from a CSV file and exported. You can group them into lists, or into segments that follow a rule, such as everyone who opened an email in the last 30 days. Campaigns go out to those lists and segments, and you can schedule them, pause them or split-test versions against each other.

Statistics show how many emails were delivered, opened, clicked or bounced, for the whole account or for one campaign, and the event log has the same detail for each message. Addresses that bounced or unsubscribed go on a suppression list, so you don't email them again by mistake. You can also check that addresses are valid before you send to them.

Elastic Email can tell your software when something happens to a message, such as a delivery, an open or a bounce, by posting it to a web address you choose (a webhook). Email that arrives at your domain can be forwarded or passed to your server too.

Setup is covered as well: verifying your sending domains, managing API keys, and running sub-accounts for clients or teams.

### For Ruby developers

- **Transactional and bulk email.** Send single messages, bulk campaigns or CSV merge-file sends.
- **Safe retries.** Pass an optional `Idempotency-Key` to a send, so a retried request returns the first result instead of sending the email twice.
- **Contacts, lists and segments.** Add, update, import, export and bulk-delete contacts.
- **Campaigns and automations.** Create, update, pause and trigger automations for a contact.
- **Templates, files and attachments.** Manage templates and uploaded files.
- **Domains.** Verify sending domains and check SPF, DKIM, tracking and certificate status.
- **Webhooks and inbound routes.** Receive delivery events, optionally signed with HMAC-SHA256 and sent as JSON, and route incoming mail.
- **Statistics, events and suppressions.** Track delivery, bounces, complaints and unsubscribes.
- **Subaccounts and security.** Manage subaccounts and API keys.
- **Plain Ruby objects.** Models are built from keyword hashes with snake_case keys, and every call has a `…_with_http_info` variant that also returns the status code and headers.

## How it works

<p align="center">
  <img src=".github/how-it-works.svg" alt="Your app calls the Elastic Email REST API through this SDK, AI agents use the hosted MCP server, and Elastic Email posts message events to your webhook endpoint" width="900" />
</p>

Your program talks to Elastic Email through this library, using an API key. AI assistants such as Claude can do many of the same things through the Elastic Email MCP server. When something happens to a message you sent, Elastic Email can post the news straight to your server as a webhook, or your program can read it from the event log later. Webhooks can be signed, so your server can check they really came from Elastic Email.

## Requirements

| Dependency | Version |
| --- | --- |
| Ruby | 2.7 or later |
| [Typhoeus](https://rubygems.org/gems/typhoeus) | `~> 1.0` (installed automatically) |

You'll also need an Elastic Email **API key**. You can create one in your [API settings](https://app.elasticemail.com/marketing/settings/new/manage-api). Each endpoint's documentation lists the access level it needs.

## Installation

Install the [`ElasticEmail`](https://rubygems.org/gems/ElasticEmail) gem from RubyGems:

```bash
gem install ElasticEmail
```

Or add it to your `Gemfile`:

<!-- BEGIN GENERATED:install -->
```ruby
gem 'ElasticEmail', '~> 5.0'
```
<!-- END GENERATED:install -->

and run `bundle install`. RubyGems installs the dependency ([Typhoeus](https://rubygems.org/gems/typhoeus)) for you.

## Quick start

> [!IMPORTANT]
> Elastic Email only sends from verified domains. Before your first send, [verify your sending domain](https://docs.elasticemail.com/docs/verify-domain) and use an address on that domain as the sender.

### Configure the client

```ruby
require 'ElasticEmail'

ElasticEmail.configure do |config|
  config.api_key['X-Auth-Token'] = ENV.fetch('ELASTICEMAIL_API_KEY')
end
```

> [!TIP]
> Keep your API key out of source code. Load it from an environment variable, Rails credentials or a secrets manager.

### Send a transactional email

```ruby
emails = ElasticEmail::EmailsApi.new

message = ElasticEmail::TransactionalEmail.new(
  recipients: ElasticEmail::TransactionalEmailRecipients.new(to: ['john.doe@example.com']),
  content: ElasticEmail::EmailContent.new(
    from: 'My App <no-reply@yourdomain.com>',
    subject: 'Welcome aboard!',
    body: [
      ElasticEmail::EmailBodyPart.new(content_type: ElasticEmail::EmailBodyType::HTML, content: '<h1>Hello!</h1><p>Thanks for signing up.</p>'),
      ElasticEmail::EmailBodyPart.new(content_type: ElasticEmail::EmailBodyType::PLAIN_TEXT, content: 'Hello! Thanks for signing up.')
    ]
  )
)

begin
  result = emails.emails_transactional_post(message)
  puts "Sent. TransactionID: #{result.data.transaction_id}, MessageID: #{result.data.message_id}"
rescue ElasticEmail::ApiError => e
  # The body is application/problem+json; its "code" is the stable reason, e.g. "validation_failed"
  puts "Elastic Email API error #{e.code}: #{e.response_body}"
end
```

Every successful call returns an envelope, and the result is in its `data` field. The `from` address must use a domain you've [verified in your Elastic Email account](https://docs.elasticemail.com/docs/verify-domain).

### Retry a send safely (Idempotency-Key)

```ruby
require 'securerandom'

# One key per logical send. Reuse it only when you retry this same send.
idempotency_key = SecureRandom.uuid

# After a timeout or connection error, call this again with the same message and the same key.
result = emails.emails_transactional_post(message, idempotency_key: idempotency_key)
puts "TransactionID: #{result.data.transaction_id}"
```

If the same key arrives again with the same request within 24 hours, Elastic Email returns the stored response of the first one (same `TransactionId` and `MessageId`) and doesn't send or charge again. Retry with an identical body: the same key with a different body gets `422` (`idempotency_key_reused`), and a retry while the first request is still running gets `409` (`idempotency_key_in_progress`). A `503` (`idempotency_key_unconfirmed`) means the key couldn't be checked, so wait as the problem's `poll` says and retry with the same key. `emails_post`, `emails_merge_file_post` and the `with_attachments` sends take the same `idempotency_key:` option, and sends without a key work as before.

### Send from a template with merge fields

```ruby
message = ElasticEmail::TransactionalEmail.new(
  recipients: ElasticEmail::TransactionalEmailRecipients.new(to: ['john.doe@example.com']),
  content: ElasticEmail::EmailContent.new(
    from: 'My App <no-reply@yourdomain.com>',
    template_name: 'welcome-template',
    merge: [ElasticEmail::EmailMergeField.new(name: 'firstname', value: 'John')]
  )
)

emails.emails_transactional_post(message)
```

### Timeouts, debugging and SSL

```ruby
ElasticEmail.configure do |config|
  config.timeout = 30          # seconds; 0 (default) means no timeout
  config.debugging = true      # log requests and responses to config.logger
  config.ssl_ca_cert = '/path/to/ca-bundle.crt'
end
```

### Create a signed webhook

Webhooks can sign every request with HMAC-SHA256 and send events as a `POST` with a JSON body. Both options are set when you create the webhook and can't be changed later. Webhooks created without them keep working as unsigned `GET` requests.

```ruby
webhooks = ElasticEmail::WebhooksApi.new

payload = ElasticEmail::WebhookToAdd.new(
  name: 'my-webhook',
  url: 'https://your-app.example.com/webhook',
  events: ElasticEmail::WebhookEventsToAdd.new(sent: true, opened: true, clicked: true),
  signing_enabled: true,
  delivery_method: ElasticEmail::WebhookDelivery::POST_JSON
)

webhook = webhooks.webhooks_post(payload)
# Returned only now: store it, e.g. as ELASTICEMAIL_WEBHOOK_SECRET.
puts webhook.data.signing_secret
```

`SigningSecret` is returned only when the webhook is created and when you rotate it with `webhooks_by_webhookid_secret_rotate_post`, so store it right away. Each signed request carries `X-ElasticEmail-Timestamp`, `X-ElasticEmail-Webhook-Id` and `X-ElasticEmail-Signature: v1=<hex>`, where the signature is `hex(HMAC-SHA256(secret, "{timestamp}\n{METHOD}\n{path and query}\n{raw body}"))`. Verify it against the raw body before you parse the JSON, reject timestamps more than 5 minutes old, and compare in constant time. The [webhooks guide](https://github.com/ElasticEmail/elasticemail-examples/blob/main/docs/webhooks.md) and the [examples repository](https://github.com/ElasticEmail/elasticemail-examples) have ready-made handlers.

## More examples

More complete, runnable samples are in the **[Elastic Email examples repository](https://github.com/ElasticEmail/elasticemail-examples)**. It covers transactional email, SMTP, webhooks, inbound email, contacts and serverless platforms across 20+ languages and frameworks.

- 💎 [Ruby examples](https://github.com/ElasticEmail/elasticemail-examples/tree/main/ruby-elasticemail-examples)
- 📂 [All examples](https://github.com/ElasticEmail/elasticemail-examples)

<details>
<summary><strong>Snippets in this repository</strong></summary>

Each snippet has a step-by-step readme. [examples/README.md](examples/README.md) shows how to install the gem, set your API key and run one.

| Function | |
| --- | --- |
| [addCampaign](examples/functions/addCampaign.rb) | [readme](examples/functions/addCampaign.md) |
| [addContacts](examples/functions/addContacts.rb) | [readme](examples/functions/addContacts.md) |
| [addList](examples/functions/addList.rb) | [readme](examples/functions/addList.md) |
| [addTemplate](examples/functions/addTemplate.rb) | [readme](examples/functions/addTemplate.md) |
| [deleteCampaign](examples/functions/deleteCampaign.rb) | [readme](examples/functions/deleteCampaign.md) |
| [deleteContact](examples/functions/deleteContact.rb) | [readme](examples/functions/deleteContact.md) |
| [deleteContacts](examples/functions/deleteContacts.rb) | [readme](examples/functions/deleteContacts.md) |
| [deleteList](examples/functions/deleteList.rb) | [readme](examples/functions/deleteList.md) |
| [deleteTemplate](examples/functions/deleteTemplate.rb) | [readme](examples/functions/deleteTemplate.md) |
| [exportContacts](examples/functions/exportContacts.rb) | [readme](examples/functions/exportContacts.md) |
| [loadCampaign](examples/functions/loadCampaign.rb) | [readme](examples/functions/loadCampaign.md) |
| [loadCampaignsStats](examples/functions/loadCampaignsStats.rb) | [readme](examples/functions/loadCampaignsStats.md) |
| [loadChannelsStats](examples/functions/loadChannelsStats.rb) | [readme](examples/functions/loadChannelsStats.md) |
| [loadList](examples/functions/loadList.rb) | [readme](examples/functions/loadList.md) |
| [loadStatistics](examples/functions/loadStatistics.rb) | [readme](examples/functions/loadStatistics.md) |
| [loadTemplate](examples/functions/loadTemplate.rb) | [readme](examples/functions/loadTemplate.md) |
| [sendBulkEmails](examples/functions/sendBulkEmails.rb) | [readme](examples/functions/sendBulkEmails.md) |
| [sendTransactionalEmails](examples/functions/sendTransactionalEmails.rb) | [readme](examples/functions/sendTransactionalEmails.md) |
| [sendTransactionalEmailsWithAttachment](examples/functions/sendTransactionalEmailsWithAttachment.rb) | [readme](examples/functions/sendTransactionalEmailsWithAttachment.md) |
| [updateCampaign](examples/functions/updateCampaign.rb) | [readme](examples/functions/updateCampaign.md) |
| [uploadContacts](examples/functions/uploadContacts.rb) | [readme](examples/functions/uploadContacts.md) |

</details>

## Authentication

| Scheme | Header | Used for |
| --- | --- | --- |
| `apikey` | `X-Auth-Token` | All API calls |

## Use with AI agents

Elastic Email hosts an MCP server at `https://mcp.elasticemail.com`. Connect Claude, Cursor, VS Code or another MCP client to it and sign in with your Elastic Email account, or send an API key in the `X-Auth-Token` header. The assistant can then send email, manage contacts, lists, segments and campaigns, and read campaign statistics for you. Setup for each client is in [elasticemail-mcp-server](https://github.com/ElasticEmail/elasticemail-mcp-server).

Things to ask an agent once it's connected:

- "How did my campaigns do this month? Rank them by click rate."
- "Add jane@example.com and tom@example.com to the Newsletter list."
- "Send a test of the Spring Sale template to me at me@example.com."
- "Pause the Black Friday campaign and tell me how many people it has reached so far."

## API limits

<!-- BEGIN GENERATED:api-limits -->
- Up to **20 concurrent connections** per account. Past the rate limit the API returns `429` with the code `rate_limited`: wait the `poll.after_seconds` it gives and retry
- A request with no response for about **50 seconds** fails with a gateway error (`5xx`)
- Up to **50 recipients** per `POST /emails/transactional` and **1000 contacts or suppressions** per upload (`413` above that). For more recipients, send one bulk `POST /emails`
<!-- END GENERATED:api-limits -->

## API reference

<!-- BEGIN GENERATED:api-reference -->
All URIs are relative to `https://api.elasticemail.com/v5`. The SDK covers **130 endpoints** across 16 API classes: `CampaignsApi`, `ContactsApi`, `DomainsApi`, `EmailsApi`, `EventsApi`, `FilesApi`, `InboundRoutesApi`, `ListsApi`, `SecurityApi`, `SegmentsApi`, `StatisticsApi`, `SubAccountsApi`, `SuppressionsApi`, `TemplatesApi`, `VerificationsApi` and `WebhooksApi`, all in the `ElasticEmail` module.

<details>
<summary><strong>Show all endpoints</strong></summary>

Class | Method | HTTP request | Description
------------ | ------------- | ------------- | -------------
*ElasticEmail::CampaignsApi* | [**campaigns_automation_by_automationname_trigger_post**](docs/CampaignsApi.md#campaigns_automation_by_automationname_trigger_post) | **POST** /campaigns/automation/{automationName}/trigger | Trigger Automation for Contact
*ElasticEmail::CampaignsApi* | [**campaigns_by_campaignname_delete**](docs/CampaignsApi.md#campaigns_by_campaignname_delete) | **DELETE** /campaigns/{campaignName} | Delete Campaign
*ElasticEmail::CampaignsApi* | [**campaigns_by_campaignname_get**](docs/CampaignsApi.md#campaigns_by_campaignname_get) | **GET** /campaigns/{campaignName} | Load Campaign
*ElasticEmail::CampaignsApi* | [**campaigns_by_campaignname_pause_put**](docs/CampaignsApi.md#campaigns_by_campaignname_pause_put) | **PUT** /campaigns/{campaignName}/pause | Pause Campaign
*ElasticEmail::CampaignsApi* | [**campaigns_by_campaignname_put**](docs/CampaignsApi.md#campaigns_by_campaignname_put) | **PUT** /campaigns/{campaignName} | Update Campaign
*ElasticEmail::CampaignsApi* | [**campaigns_get**](docs/CampaignsApi.md#campaigns_get) | **GET** /campaigns | List Campaigns
*ElasticEmail::CampaignsApi* | [**campaigns_post**](docs/CampaignsApi.md#campaigns_post) | **POST** /campaigns | Add Campaign
*ElasticEmail::ContactsApi* | [**contacts_by_email_delete**](docs/ContactsApi.md#contacts_by_email_delete) | **DELETE** /contacts/{email} | Delete Contact
*ElasticEmail::ContactsApi* | [**contacts_by_email_get**](docs/ContactsApi.md#contacts_by_email_get) | **GET** /contacts/{email} | Get Contact
*ElasticEmail::ContactsApi* | [**contacts_by_email_history_get**](docs/ContactsApi.md#contacts_by_email_history_get) | **GET** /contacts/{email}/history | Load Contact History
*ElasticEmail::ContactsApi* | [**contacts_by_email_patch**](docs/ContactsApi.md#contacts_by_email_patch) | **PATCH** /contacts/{email} | Update Contact
*ElasticEmail::ContactsApi* | [**contacts_delete_by_rule_post**](docs/ContactsApi.md#contacts_delete_by_rule_post) | **POST** /contacts/delete/by-rule | Delete Contacts by Rule
*ElasticEmail::ContactsApi* | [**contacts_delete_post**](docs/ContactsApi.md#contacts_delete_post) | **POST** /contacts/delete | Delete Contacts
*ElasticEmail::ContactsApi* | [**contacts_export_all_post**](docs/ContactsApi.md#contacts_export_all_post) | **POST** /contacts/export/all | Export All Contacts
*ElasticEmail::ContactsApi* | [**contacts_export_by_id_status_get**](docs/ContactsApi.md#contacts_export_by_id_status_get) | **GET** /contacts/export/{id}/status | Get Contact Export Status
*ElasticEmail::ContactsApi* | [**contacts_export_by_rule_post**](docs/ContactsApi.md#contacts_export_by_rule_post) | **POST** /contacts/export/by-rule | Export Contacts by Rule
*ElasticEmail::ContactsApi* | [**contacts_export_post**](docs/ContactsApi.md#contacts_export_post) | **POST** /contacts/export | Export Contacts
*ElasticEmail::ContactsApi* | [**contacts_get**](docs/ContactsApi.md#contacts_get) | **GET** /contacts | List Contacts
*ElasticEmail::ContactsApi* | [**contacts_import_from_url_post**](docs/ContactsApi.md#contacts_import_from_url_post) | **POST** /contacts/import/from-url | Import Contacts from URL
*ElasticEmail::ContactsApi* | [**contacts_import_post**](docs/ContactsApi.md#contacts_import_post) | **POST** /contacts/import | Import Contacts
*ElasticEmail::ContactsApi* | [**contacts_post**](docs/ContactsApi.md#contacts_post) | **POST** /contacts | Add Contacts
*ElasticEmail::DomainsApi* | [**domains_by_domain_delete**](docs/DomainsApi.md#domains_by_domain_delete) | **DELETE** /domains/{domain} | Delete Domain
*ElasticEmail::DomainsApi* | [**domains_by_domain_dkim_post**](docs/DomainsApi.md#domains_by_domain_dkim_post) | **POST** /domains/{domain}/dkim | Generate DKIM Keys
*ElasticEmail::DomainsApi* | [**domains_by_domain_get**](docs/DomainsApi.md#domains_by_domain_get) | **GET** /domains/{domain} | Load Domain
*ElasticEmail::DomainsApi* | [**domains_by_domain_put**](docs/DomainsApi.md#domains_by_domain_put) | **PUT** /domains/{domain} | Update Domain
*ElasticEmail::DomainsApi* | [**domains_by_domain_restricted_get**](docs/DomainsApi.md#domains_by_domain_restricted_get) | **GET** /domains/{domain}/restricted | Check Domain Restriction
*ElasticEmail::DomainsApi* | [**domains_by_domain_verification_put**](docs/DomainsApi.md#domains_by_domain_verification_put) | **PUT** /domains/{domain}/verification | Verify Domain
*ElasticEmail::DomainsApi* | [**domains_by_email_default_patch**](docs/DomainsApi.md#domains_by_email_default_patch) | **PATCH** /domains/{email}/default | Set Default Sender
*ElasticEmail::DomainsApi* | [**domains_get**](docs/DomainsApi.md#domains_get) | **GET** /domains | List Domains
*ElasticEmail::DomainsApi* | [**domains_post**](docs/DomainsApi.md#domains_post) | **POST** /domains | Add Domain
*ElasticEmail::EmailsApi* | [**emails_by_messageid_view_get**](docs/EmailsApi.md#emails_by_messageid_view_get) | **GET** /emails/{messageId}/view | View Email
*ElasticEmail::EmailsApi* | [**emails_by_transactionid_status_get**](docs/EmailsApi.md#emails_by_transactionid_status_get) | **GET** /emails/{transactionId}/status | Get Send Status
*ElasticEmail::EmailsApi* | [**emails_merge_file_post**](docs/EmailsApi.md#emails_merge_file_post) | **POST** /emails/merge-file | Send Email To A CSV File
*ElasticEmail::EmailsApi* | [**emails_post**](docs/EmailsApi.md#emails_post) | **POST** /emails | Send Bulk Email
*ElasticEmail::EmailsApi* | [**emails_transactional_post**](docs/EmailsApi.md#emails_transactional_post) | **POST** /emails/transactional | Send Transactional Email
*ElasticEmail::EmailsApi* | [**emails_transactional_with_attachments_post**](docs/EmailsApi.md#emails_transactional_with_attachments_post) | **POST** /emails/transactional/with-attachments | Send Transactional Email With Attachments
*ElasticEmail::EmailsApi* | [**emails_with_attachments_post**](docs/EmailsApi.md#emails_with_attachments_post) | **POST** /emails/with-attachments | Send Bulk Email With Attachments
*ElasticEmail::EventsApi* | [**events_by_transactionid_get**](docs/EventsApi.md#events_by_transactionid_get) | **GET** /events/{transactionId} | List Transaction Events
*ElasticEmail::EventsApi* | [**events_channels_by_name_export_post**](docs/EventsApi.md#events_channels_by_name_export_post) | **POST** /events/channels/{name}/export | Export Channel Events
*ElasticEmail::EventsApi* | [**events_channels_by_name_get**](docs/EventsApi.md#events_channels_by_name_get) | **GET** /events/channels/{name} | List Channel Events
*ElasticEmail::EventsApi* | [**events_channels_export_by_id_status_get**](docs/EventsApi.md#events_channels_export_by_id_status_get) | **GET** /events/channels/export/{id}/status | Get Channel Event Export Status
*ElasticEmail::EventsApi* | [**events_export_by_id_status_get**](docs/EventsApi.md#events_export_by_id_status_get) | **GET** /events/export/{id}/status | Get Event Export Status
*ElasticEmail::EventsApi* | [**events_export_post**](docs/EventsApi.md#events_export_post) | **POST** /events/export | Export Events
*ElasticEmail::EventsApi* | [**events_get**](docs/EventsApi.md#events_get) | **GET** /events | List Events
*ElasticEmail::EventsApi* | [**events_messages_by_msgid_get**](docs/EventsApi.md#events_messages_by_msgid_get) | **GET** /events/messages/{msgid} | Load Message Event History
*ElasticEmail::FilesApi* | [**files_by_name_delete**](docs/FilesApi.md#files_by_name_delete) | **DELETE** /files/{name} | Delete File
*ElasticEmail::FilesApi* | [**files_by_name_get**](docs/FilesApi.md#files_by_name_get) | **GET** /files/{name} | Download File
*ElasticEmail::FilesApi* | [**files_by_name_info_get**](docs/FilesApi.md#files_by_name_info_get) | **GET** /files/{name}/info | Load File Details
*ElasticEmail::FilesApi* | [**files_get**](docs/FilesApi.md#files_get) | **GET** /files | List Files
*ElasticEmail::FilesApi* | [**files_post**](docs/FilesApi.md#files_post) | **POST** /files | Upload File
*ElasticEmail::InboundRoutesApi* | [**inboundroutes_by_routeid_delete**](docs/InboundRoutesApi.md#inboundroutes_by_routeid_delete) | **DELETE** /inbound-routes/{routeId} | Delete Inbound Route
*ElasticEmail::InboundRoutesApi* | [**inboundroutes_by_routeid_get**](docs/InboundRoutesApi.md#inboundroutes_by_routeid_get) | **GET** /inbound-routes/{routeId} | Load Inbound Route
*ElasticEmail::InboundRoutesApi* | [**inboundroutes_by_routeid_patch**](docs/InboundRoutesApi.md#inboundroutes_by_routeid_patch) | **PATCH** /inbound-routes/{routeId} | Update Inbound Route
*ElasticEmail::InboundRoutesApi* | [**inboundroutes_get**](docs/InboundRoutesApi.md#inboundroutes_get) | **GET** /inbound-routes | List Inbound Routes
*ElasticEmail::InboundRoutesApi* | [**inboundroutes_order_put**](docs/InboundRoutesApi.md#inboundroutes_order_put) | **PUT** /inbound-routes/order | Change Inbound Route Order
*ElasticEmail::InboundRoutesApi* | [**inboundroutes_post**](docs/InboundRoutesApi.md#inboundroutes_post) | **POST** /inbound-routes | Add Inbound Route
*ElasticEmail::ListsApi* | [**lists_by_listname_contacts_all_post**](docs/ListsApi.md#lists_by_listname_contacts_all_post) | **POST** /lists/{listName}/contacts/all | Add All Contacts to List
*ElasticEmail::ListsApi* | [**lists_by_listname_contacts_by_rule_post**](docs/ListsApi.md#lists_by_listname_contacts_by_rule_post) | **POST** /lists/{listName}/contacts/by-rule | Add Contacts to List by Rule
*ElasticEmail::ListsApi* | [**lists_by_listname_contacts_get**](docs/ListsApi.md#lists_by_listname_contacts_get) | **GET** /lists/{listName}/contacts | List Contacts in List
*ElasticEmail::ListsApi* | [**lists_by_listname_contacts_post**](docs/ListsApi.md#lists_by_listname_contacts_post) | **POST** /lists/{listName}/contacts | Add Contacts to List
*ElasticEmail::ListsApi* | [**lists_by_listname_contacts_remove_all_post**](docs/ListsApi.md#lists_by_listname_contacts_remove_all_post) | **POST** /lists/{listName}/contacts/remove/all | Remove All Contacts from List
*ElasticEmail::ListsApi* | [**lists_by_listname_contacts_remove_by_rule_post**](docs/ListsApi.md#lists_by_listname_contacts_remove_by_rule_post) | **POST** /lists/{listName}/contacts/remove/by-rule | Remove Contacts from List by Rule
*ElasticEmail::ListsApi* | [**lists_by_listname_contacts_remove_post**](docs/ListsApi.md#lists_by_listname_contacts_remove_post) | **POST** /lists/{listName}/contacts/remove | Remove Contacts from List
*ElasticEmail::ListsApi* | [**lists_by_listname_delete**](docs/ListsApi.md#lists_by_listname_delete) | **DELETE** /lists/{listName} | Delete List
*ElasticEmail::ListsApi* | [**lists_by_listname_get**](docs/ListsApi.md#lists_by_listname_get) | **GET** /lists/{listName} | Get List
*ElasticEmail::ListsApi* | [**lists_by_listname_patch**](docs/ListsApi.md#lists_by_listname_patch) | **PATCH** /lists/{listName} | Update List
*ElasticEmail::ListsApi* | [**lists_get**](docs/ListsApi.md#lists_get) | **GET** /lists | List Lists
*ElasticEmail::ListsApi* | [**lists_post**](docs/ListsApi.md#lists_post) | **POST** /lists | Add List
*ElasticEmail::SecurityApi* | [**security_apikeys_by_name_delete**](docs/SecurityApi.md#security_apikeys_by_name_delete) | **DELETE** /security/apikeys/{name} | Delete API Key
*ElasticEmail::SecurityApi* | [**security_apikeys_by_name_get**](docs/SecurityApi.md#security_apikeys_by_name_get) | **GET** /security/apikeys/{name} | Load API Key
*ElasticEmail::SecurityApi* | [**security_apikeys_by_name_patch**](docs/SecurityApi.md#security_apikeys_by_name_patch) | **PATCH** /security/apikeys/{name} | Update API Key
*ElasticEmail::SecurityApi* | [**security_apikeys_get**](docs/SecurityApi.md#security_apikeys_get) | **GET** /security/apikeys | List API Keys
*ElasticEmail::SecurityApi* | [**security_apikeys_post**](docs/SecurityApi.md#security_apikeys_post) | **POST** /security/apikeys | Add API Key
*ElasticEmail::SecurityApi* | [**security_smtp_by_name_delete**](docs/SecurityApi.md#security_smtp_by_name_delete) | **DELETE** /security/smtp/{name} | Delete SMTP Credential
*ElasticEmail::SecurityApi* | [**security_smtp_by_name_get**](docs/SecurityApi.md#security_smtp_by_name_get) | **GET** /security/smtp/{name} | Load SMTP Credential
*ElasticEmail::SecurityApi* | [**security_smtp_by_name_patch**](docs/SecurityApi.md#security_smtp_by_name_patch) | **PATCH** /security/smtp/{name} | Update SMTP Credential
*ElasticEmail::SecurityApi* | [**security_smtp_get**](docs/SecurityApi.md#security_smtp_get) | **GET** /security/smtp | List SMTP Credentials
*ElasticEmail::SecurityApi* | [**security_smtp_post**](docs/SecurityApi.md#security_smtp_post) | **POST** /security/smtp | Add SMTP Credential
*ElasticEmail::SegmentsApi* | [**segments_by_segmentname_delete**](docs/SegmentsApi.md#segments_by_segmentname_delete) | **DELETE** /segments/{segmentName} | Delete Segment
*ElasticEmail::SegmentsApi* | [**segments_by_segmentname_get**](docs/SegmentsApi.md#segments_by_segmentname_get) | **GET** /segments/{segmentName} | Get Segment
*ElasticEmail::SegmentsApi* | [**segments_by_segmentname_patch**](docs/SegmentsApi.md#segments_by_segmentname_patch) | **PATCH** /segments/{segmentName} | Update Segment
*ElasticEmail::SegmentsApi* | [**segments_get**](docs/SegmentsApi.md#segments_get) | **GET** /segments | List Segments
*ElasticEmail::SegmentsApi* | [**segments_post**](docs/SegmentsApi.md#segments_post) | **POST** /segments | Add Segment
*ElasticEmail::StatisticsApi* | [**statistics_campaigns_by_name_get**](docs/StatisticsApi.md#statistics_campaigns_by_name_get) | **GET** /statistics/campaigns/{name} | Load Campaign Statistics
*ElasticEmail::StatisticsApi* | [**statistics_campaigns_get**](docs/StatisticsApi.md#statistics_campaigns_get) | **GET** /statistics/campaigns | List Campaign Statistics
*ElasticEmail::StatisticsApi* | [**statistics_channels_by_name_get**](docs/StatisticsApi.md#statistics_channels_by_name_get) | **GET** /statistics/channels/{name} | Load Channel Statistics
*ElasticEmail::StatisticsApi* | [**statistics_channels_get**](docs/StatisticsApi.md#statistics_channels_get) | **GET** /statistics/channels | List Channel Statistics
*ElasticEmail::StatisticsApi* | [**statistics_get**](docs/StatisticsApi.md#statistics_get) | **GET** /statistics | Load Account Statistics
*ElasticEmail::SubAccountsApi* | [**subaccounts_by_email_credits_patch**](docs/SubAccountsApi.md#subaccounts_by_email_credits_patch) | **PATCH** /subaccounts/{email}/credits | Change Subaccount Credits
*ElasticEmail::SubAccountsApi* | [**subaccounts_by_email_delete**](docs/SubAccountsApi.md#subaccounts_by_email_delete) | **DELETE** /subaccounts/{email} | Request Subaccount Deletion
*ElasticEmail::SubAccountsApi* | [**subaccounts_by_email_get**](docs/SubAccountsApi.md#subaccounts_by_email_get) | **GET** /subaccounts/{email} | Load Subaccount
*ElasticEmail::SubAccountsApi* | [**subaccounts_by_email_settings_email_patch**](docs/SubAccountsApi.md#subaccounts_by_email_settings_email_patch) | **PATCH** /subaccounts/{email}/settings/email | Update Subaccount Email Settings
*ElasticEmail::SubAccountsApi* | [**subaccounts_get**](docs/SubAccountsApi.md#subaccounts_get) | **GET** /subaccounts | List Subaccounts
*ElasticEmail::SubAccountsApi* | [**subaccounts_post**](docs/SubAccountsApi.md#subaccounts_post) | **POST** /subaccounts | Add Subaccount
*ElasticEmail::SuppressionsApi* | [**suppressions_bounces_get**](docs/SuppressionsApi.md#suppressions_bounces_get) | **GET** /suppressions/bounces | List Bounced Suppressions
*ElasticEmail::SuppressionsApi* | [**suppressions_bounces_import_post**](docs/SuppressionsApi.md#suppressions_bounces_import_post) | **POST** /suppressions/bounces/import | Import Bounced Suppressions
*ElasticEmail::SuppressionsApi* | [**suppressions_bounces_post**](docs/SuppressionsApi.md#suppressions_bounces_post) | **POST** /suppressions/bounces | Add Bounced Suppressions
*ElasticEmail::SuppressionsApi* | [**suppressions_by_email_delete**](docs/SuppressionsApi.md#suppressions_by_email_delete) | **DELETE** /suppressions/{email} | Delete Suppression
*ElasticEmail::SuppressionsApi* | [**suppressions_by_email_get**](docs/SuppressionsApi.md#suppressions_by_email_get) | **GET** /suppressions/{email} | Get Suppression
*ElasticEmail::SuppressionsApi* | [**suppressions_complaints_get**](docs/SuppressionsApi.md#suppressions_complaints_get) | **GET** /suppressions/complaints | List Complaint Suppressions
*ElasticEmail::SuppressionsApi* | [**suppressions_complaints_import_post**](docs/SuppressionsApi.md#suppressions_complaints_import_post) | **POST** /suppressions/complaints/import | Import Complaint Suppressions
*ElasticEmail::SuppressionsApi* | [**suppressions_complaints_post**](docs/SuppressionsApi.md#suppressions_complaints_post) | **POST** /suppressions/complaints | Add Complaint Suppressions
*ElasticEmail::SuppressionsApi* | [**suppressions_get**](docs/SuppressionsApi.md#suppressions_get) | **GET** /suppressions | List Suppressions
*ElasticEmail::SuppressionsApi* | [**suppressions_post**](docs/SuppressionsApi.md#suppressions_post) | **POST** /suppressions | Add Suppressions
*ElasticEmail::SuppressionsApi* | [**suppressions_unsubscribes_get**](docs/SuppressionsApi.md#suppressions_unsubscribes_get) | **GET** /suppressions/unsubscribes | List Unsubscribed Suppressions
*ElasticEmail::SuppressionsApi* | [**suppressions_unsubscribes_import_post**](docs/SuppressionsApi.md#suppressions_unsubscribes_import_post) | **POST** /suppressions/unsubscribes/import | Import Unsubscribed Suppressions
*ElasticEmail::SuppressionsApi* | [**suppressions_unsubscribes_post**](docs/SuppressionsApi.md#suppressions_unsubscribes_post) | **POST** /suppressions/unsubscribes | Add Unsubscribed Suppressions
*ElasticEmail::TemplatesApi* | [**templates_by_templatename_delete**](docs/TemplatesApi.md#templates_by_templatename_delete) | **DELETE** /templates/{templateName} | Delete Template
*ElasticEmail::TemplatesApi* | [**templates_by_templatename_get**](docs/TemplatesApi.md#templates_by_templatename_get) | **GET** /templates/{templateName} | Get Template
*ElasticEmail::TemplatesApi* | [**templates_by_templatename_put**](docs/TemplatesApi.md#templates_by_templatename_put) | **PUT** /templates/{templateName} | Update Template
*ElasticEmail::TemplatesApi* | [**templates_categories_list_get**](docs/TemplatesApi.md#templates_categories_list_get) | **GET** /templates/categories/list | List Templates by Category
*ElasticEmail::TemplatesApi* | [**templates_get**](docs/TemplatesApi.md#templates_get) | **GET** /templates | List Templates
*ElasticEmail::TemplatesApi* | [**templates_post**](docs/TemplatesApi.md#templates_post) | **POST** /templates | Add Template
*ElasticEmail::VerificationsApi* | [**verifications_by_email_delete**](docs/VerificationsApi.md#verifications_by_email_delete) | **DELETE** /verifications/{email} | Delete Email Verification
*ElasticEmail::VerificationsApi* | [**verifications_by_email_get**](docs/VerificationsApi.md#verifications_by_email_get) | **GET** /verifications/{email} | Get Email Verification
*ElasticEmail::VerificationsApi* | [**verifications_by_email_post**](docs/VerificationsApi.md#verifications_by_email_post) | **POST** /verifications/{email} | Verify Email
*ElasticEmail::VerificationsApi* | [**verifications_files_by_id_delete**](docs/VerificationsApi.md#verifications_files_by_id_delete) | **DELETE** /verifications/files/{id} | Delete Verification File
*ElasticEmail::VerificationsApi* | [**verifications_files_by_id_download_get**](docs/VerificationsApi.md#verifications_files_by_id_download_get) | **GET** /verifications/files/{id}/download | Get Verification File Download
*ElasticEmail::VerificationsApi* | [**verifications_files_by_id_get**](docs/VerificationsApi.md#verifications_files_by_id_get) | **GET** /verifications/files/{id} | Get Verification File
*ElasticEmail::VerificationsApi* | [**verifications_files_by_id_results_get**](docs/VerificationsApi.md#verifications_files_by_id_results_get) | **GET** /verifications/files/{id}/results | List Verification File Results
*ElasticEmail::VerificationsApi* | [**verifications_files_by_id_start_post**](docs/VerificationsApi.md#verifications_files_by_id_start_post) | **POST** /verifications/files/{id}/start | Start Verification File
*ElasticEmail::VerificationsApi* | [**verifications_files_get**](docs/VerificationsApi.md#verifications_files_get) | **GET** /verifications/files | List Verification Files
*ElasticEmail::VerificationsApi* | [**verifications_files_post**](docs/VerificationsApi.md#verifications_files_post) | **POST** /verifications/files | Upload Verification File
*ElasticEmail::VerificationsApi* | [**verifications_get**](docs/VerificationsApi.md#verifications_get) | **GET** /verifications | List Email Verifications
*ElasticEmail::WebhooksApi* | [**webhooks_by_webhookid_delete**](docs/WebhooksApi.md#webhooks_by_webhookid_delete) | **DELETE** /webhooks/{webhookId} | Delete Webhook
*ElasticEmail::WebhooksApi* | [**webhooks_by_webhookid_get**](docs/WebhooksApi.md#webhooks_by_webhookid_get) | **GET** /webhooks/{webhookId} | Load Webhook
*ElasticEmail::WebhooksApi* | [**webhooks_by_webhookid_patch**](docs/WebhooksApi.md#webhooks_by_webhookid_patch) | **PATCH** /webhooks/{webhookId} | Update Webhook
*ElasticEmail::WebhooksApi* | [**webhooks_by_webhookid_secret_rotate_post**](docs/WebhooksApi.md#webhooks_by_webhookid_secret_rotate_post) | **POST** /webhooks/{webhookId}/secret/rotate | Rotate Webhook Signing Secret
*ElasticEmail::WebhooksApi* | [**webhooks_get**](docs/WebhooksApi.md#webhooks_get) | **GET** /webhooks | List Webhooks
*ElasticEmail::WebhooksApi* | [**webhooks_post**](docs/WebhooksApi.md#webhooks_post) | **POST** /webhooks | Add Webhook

</details>
<!-- END GENERATED:api-reference -->

## Models

<!-- BEGIN GENERATED:models -->
<details>
<summary><strong>Show all 221 models</strong></summary>

 - [ElasticEmail::AccessLevel](docs/AccessLevel.md)
 - [ElasticEmail::Api5Actor](docs/Api5Actor.md)
 - [ElasticEmail::Api5AgentNote](docs/Api5AgentNote.md)
 - [ElasticEmail::Api5Blocker](docs/Api5Blocker.md)
 - [ElasticEmail::Api5DnsRecord](docs/Api5DnsRecord.md)
 - [ElasticEmail::Api5Envelope](docs/Api5Envelope.md)
 - [ElasticEmail::Api5Meta](docs/Api5Meta.md)
 - [ElasticEmail::Api5NextStep](docs/Api5NextStep.md)
 - [ElasticEmail::Api5Operation](docs/Api5Operation.md)
 - [ElasticEmail::Api5Page](docs/Api5Page.md)
 - [ElasticEmail::Api5Poll](docs/Api5Poll.md)
 - [ElasticEmail::Api5Problem](docs/Api5Problem.md)
 - [ElasticEmail::Api5RequestBody](docs/Api5RequestBody.md)
 - [ElasticEmail::Api5RequestPart](docs/Api5RequestPart.md)
 - [ElasticEmail::Api5State](docs/Api5State.md)
 - [ElasticEmail::ApiKeyChanges](docs/ApiKeyChanges.md)
 - [ElasticEmail::ApiKeyDetails](docs/ApiKeyDetails.md)
 - [ElasticEmail::ApiKeyDetailsApi5Envelope](docs/ApiKeyDetailsApi5Envelope.md)
 - [ElasticEmail::ApiKeyDetailsListApi5Envelope](docs/ApiKeyDetailsListApi5Envelope.md)
 - [ElasticEmail::ApiKeyPreset](docs/ApiKeyPreset.md)
 - [ElasticEmail::ApiKeyToAdd](docs/ApiKeyToAdd.md)
 - [ElasticEmail::BulkEmail](docs/BulkEmail.md)
 - [ElasticEmail::BulkEmailRecipient](docs/BulkEmailRecipient.md)
 - [ElasticEmail::CampaignContent](docs/CampaignContent.md)
 - [ElasticEmail::CampaignDeliveryOptimization](docs/CampaignDeliveryOptimization.md)
 - [ElasticEmail::CampaignDetails](docs/CampaignDetails.md)
 - [ElasticEmail::CampaignDetailsApi5Envelope](docs/CampaignDetailsApi5Envelope.md)
 - [ElasticEmail::CampaignDetailsListApi5Envelope](docs/CampaignDetailsListApi5Envelope.md)
 - [ElasticEmail::CampaignOptions](docs/CampaignOptions.md)
 - [ElasticEmail::CampaignRecipients](docs/CampaignRecipients.md)
 - [ElasticEmail::CampaignSplitOptimization](docs/CampaignSplitOptimization.md)
 - [ElasticEmail::CampaignSplitOptions](docs/CampaignSplitOptions.md)
 - [ElasticEmail::CampaignStatus](docs/CampaignStatus.md)
 - [ElasticEmail::CampaignToSave](docs/CampaignToSave.md)
 - [ElasticEmail::CampaignUtm](docs/CampaignUtm.md)
 - [ElasticEmail::ChannelStatisticsSummary](docs/ChannelStatisticsSummary.md)
 - [ElasticEmail::ChannelStatisticsSummaryApi5Envelope](docs/ChannelStatisticsSummaryApi5Envelope.md)
 - [ElasticEmail::ChannelStatisticsSummaryListApi5Envelope](docs/ChannelStatisticsSummaryListApi5Envelope.md)
 - [ElasticEmail::ConsentTracking](docs/ConsentTracking.md)
 - [ElasticEmail::ContactActivity](docs/ContactActivity.md)
 - [ElasticEmail::ContactAddOutcome](docs/ContactAddOutcome.md)
 - [ElasticEmail::ContactAddition](docs/ContactAddition.md)
 - [ElasticEmail::ContactAdditions](docs/ContactAdditions.md)
 - [ElasticEmail::ContactAdditionsApi5Envelope](docs/ContactAdditionsApi5Envelope.md)
 - [ElasticEmail::ContactChanges](docs/ContactChanges.md)
 - [ElasticEmail::ContactConsent](docs/ContactConsent.md)
 - [ElasticEmail::ContactCustomField](docs/ContactCustomField.md)
 - [ElasticEmail::ContactDeleteOutcome](docs/ContactDeleteOutcome.md)
 - [ElasticEmail::ContactDeletion](docs/ContactDeletion.md)
 - [ElasticEmail::ContactDeletions](docs/ContactDeletions.md)
 - [ElasticEmail::ContactDeletionsApi5Envelope](docs/ContactDeletionsApi5Envelope.md)
 - [ElasticEmail::ContactDetails](docs/ContactDetails.md)
 - [ElasticEmail::ContactDetailsApi5Envelope](docs/ContactDetailsApi5Envelope.md)
 - [ElasticEmail::ContactDetailsListApi5Envelope](docs/ContactDetailsListApi5Envelope.md)
 - [ElasticEmail::ContactExport](docs/ContactExport.md)
 - [ElasticEmail::ContactExportApi5Envelope](docs/ContactExportApi5Envelope.md)
 - [ElasticEmail::ContactExportCompressionFormat](docs/ContactExportCompressionFormat.md)
 - [ElasticEmail::ContactExportFileFormat](docs/ContactExportFileFormat.md)
 - [ElasticEmail::ContactExportStatus](docs/ContactExportStatus.md)
 - [ElasticEmail::ContactExportStatusApi5Envelope](docs/ContactExportStatusApi5Envelope.md)
 - [ElasticEmail::ContactHistoryEvent](docs/ContactHistoryEvent.md)
 - [ElasticEmail::ContactHistoryEventListApi5Envelope](docs/ContactHistoryEventListApi5Envelope.md)
 - [ElasticEmail::ContactHistoryEventType](docs/ContactHistoryEventType.md)
 - [ElasticEmail::ContactImport](docs/ContactImport.md)
 - [ElasticEmail::ContactImportApi5Envelope](docs/ContactImportApi5Envelope.md)
 - [ElasticEmail::ContactImportFromUrl](docs/ContactImportFromUrl.md)
 - [ElasticEmail::ContactSelectionByEmails](docs/ContactSelectionByEmails.md)
 - [ElasticEmail::ContactSelectionByRule](docs/ContactSelectionByRule.md)
 - [ElasticEmail::ContactSource](docs/ContactSource.md)
 - [ElasticEmail::ContactStatus](docs/ContactStatus.md)
 - [ElasticEmail::ContactToAdd](docs/ContactToAdd.md)
 - [ElasticEmail::ContactsDeleted](docs/ContactsDeleted.md)
 - [ElasticEmail::ContactsDeletedApi5Envelope](docs/ContactsDeletedApi5Envelope.md)
 - [ElasticEmail::ContactsToAdd](docs/ContactsToAdd.md)
 - [ElasticEmail::CreditChange](docs/CreditChange.md)
 - [ElasticEmail::DomainBounces](docs/DomainBounces.md)
 - [ElasticEmail::DomainCertificate](docs/DomainCertificate.md)
 - [ElasticEmail::DomainCertificateStatus](docs/DomainCertificateStatus.md)
 - [ElasticEmail::DomainDetails](docs/DomainDetails.md)
 - [ElasticEmail::DomainDetailsApi5Envelope](docs/DomainDetailsApi5Envelope.md)
 - [ElasticEmail::DomainDetailsListApi5Envelope](docs/DomainDetailsListApi5Envelope.md)
 - [ElasticEmail::DomainDkimRecord](docs/DomainDkimRecord.md)
 - [ElasticEmail::DomainDkimRecordApi5Envelope](docs/DomainDkimRecordApi5Envelope.md)
 - [ElasticEmail::DomainDnsChecks](docs/DomainDnsChecks.md)
 - [ElasticEmail::DomainRestriction](docs/DomainRestriction.md)
 - [ElasticEmail::DomainRestrictionApi5Envelope](docs/DomainRestrictionApi5Envelope.md)
 - [ElasticEmail::DomainToAdd](docs/DomainToAdd.md)
 - [ElasticEmail::DomainToUpdate](docs/DomainToUpdate.md)
 - [ElasticEmail::DomainTracking](docs/DomainTracking.md)
 - [ElasticEmail::DomainTrackingStatus](docs/DomainTrackingStatus.md)
 - [ElasticEmail::DomainTrackingType](docs/DomainTrackingType.md)
 - [ElasticEmail::EmailBodyPart](docs/EmailBodyPart.md)
 - [ElasticEmail::EmailBodyType](docs/EmailBodyType.md)
 - [ElasticEmail::EmailContent](docs/EmailContent.md)
 - [ElasticEmail::EmailEncoding](docs/EmailEncoding.md)
 - [ElasticEmail::EmailFailureReason](docs/EmailFailureReason.md)
 - [ElasticEmail::EmailHeader](docs/EmailHeader.md)
 - [ElasticEmail::EmailMergeField](docs/EmailMergeField.md)
 - [ElasticEmail::EmailMessage](docs/EmailMessage.md)
 - [ElasticEmail::EmailMessageApi5Envelope](docs/EmailMessageApi5Envelope.md)
 - [ElasticEmail::EmailMessageAttachment](docs/EmailMessageAttachment.md)
 - [ElasticEmail::EmailMessageStatus](docs/EmailMessageStatus.md)
 - [ElasticEmail::EmailOptions](docs/EmailOptions.md)
 - [ElasticEmail::EmailPredictedVerificationStatus](docs/EmailPredictedVerificationStatus.md)
 - [ElasticEmail::EmailRecipientFailure](docs/EmailRecipientFailure.md)
 - [ElasticEmail::EmailSendResult](docs/EmailSendResult.md)
 - [ElasticEmail::EmailSendResultApi5Envelope](docs/EmailSendResultApi5Envelope.md)
 - [ElasticEmail::EmailSettings](docs/EmailSettings.md)
 - [ElasticEmail::EmailSettingsChanges](docs/EmailSettingsChanges.md)
 - [ElasticEmail::EmailTransactionProgress](docs/EmailTransactionProgress.md)
 - [ElasticEmail::EmailTransactionRecipients](docs/EmailTransactionRecipients.md)
 - [ElasticEmail::EmailTransactionStatus](docs/EmailTransactionStatus.md)
 - [ElasticEmail::EmailTransactionStatusApi5Envelope](docs/EmailTransactionStatusApi5Envelope.md)
 - [ElasticEmail::EmailUtm](docs/EmailUtm.md)
 - [ElasticEmail::EmailVerification](docs/EmailVerification.md)
 - [ElasticEmail::EmailVerificationApi5Envelope](docs/EmailVerificationApi5Envelope.md)
 - [ElasticEmail::EmailVerificationListApi5Envelope](docs/EmailVerificationListApi5Envelope.md)
 - [ElasticEmail::EmailVerificationStatus](docs/EmailVerificationStatus.md)
 - [ElasticEmail::EmailsToSuppress](docs/EmailsToSuppress.md)
 - [ElasticEmail::EventDetails](docs/EventDetails.md)
 - [ElasticEmail::EventDetailsListApi5Envelope](docs/EventDetailsListApi5Envelope.md)
 - [ElasticEmail::EventExport](docs/EventExport.md)
 - [ElasticEmail::EventExportApi5Envelope](docs/EventExportApi5Envelope.md)
 - [ElasticEmail::EventExportCompressionFormat](docs/EventExportCompressionFormat.md)
 - [ElasticEmail::EventExportFileFormat](docs/EventExportFileFormat.md)
 - [ElasticEmail::EventExportStatus](docs/EventExportStatus.md)
 - [ElasticEmail::EventExportStatusApi5Envelope](docs/EventExportStatusApi5Envelope.md)
 - [ElasticEmail::EventHorizon](docs/EventHorizon.md)
 - [ElasticEmail::EventMessageCategory](docs/EventMessageCategory.md)
 - [ElasticEmail::EventOrderBy](docs/EventOrderBy.md)
 - [ElasticEmail::EventType](docs/EventType.md)
 - [ElasticEmail::InboundAction](docs/InboundAction.md)
 - [ElasticEmail::InboundFilterType](docs/InboundFilterType.md)
 - [ElasticEmail::InboundRouteChanges](docs/InboundRouteChanges.md)
 - [ElasticEmail::InboundRouteDetails](docs/InboundRouteDetails.md)
 - [ElasticEmail::InboundRouteDetailsApi5Envelope](docs/InboundRouteDetailsApi5Envelope.md)
 - [ElasticEmail::InboundRouteDetailsListApi5Envelope](docs/InboundRouteDetailsListApi5Envelope.md)
 - [ElasticEmail::InboundRouteOrder](docs/InboundRouteOrder.md)
 - [ElasticEmail::InboundRouteToAdd](docs/InboundRouteToAdd.md)
 - [ElasticEmail::ListChanges](docs/ListChanges.md)
 - [ElasticEmail::ListContactChange](docs/ListContactChange.md)
 - [ElasticEmail::ListContactChanges](docs/ListContactChanges.md)
 - [ElasticEmail::ListContactChangesApi5Envelope](docs/ListContactChangesApi5Envelope.md)
 - [ElasticEmail::ListContactEmails](docs/ListContactEmails.md)
 - [ElasticEmail::ListContactOutcome](docs/ListContactOutcome.md)
 - [ElasticEmail::ListContactRule](docs/ListContactRule.md)
 - [ElasticEmail::ListDetails](docs/ListDetails.md)
 - [ElasticEmail::ListDetailsApi5Envelope](docs/ListDetailsApi5Envelope.md)
 - [ElasticEmail::ListDetailsListApi5Envelope](docs/ListDetailsListApi5Envelope.md)
 - [ElasticEmail::ListToAdd](docs/ListToAdd.md)
 - [ElasticEmail::ListedTemplateScope](docs/ListedTemplateScope.md)
 - [ElasticEmail::MergeFileEmail](docs/MergeFileEmail.md)
 - [ElasticEmail::MessageEvent](docs/MessageEvent.md)
 - [ElasticEmail::MessageEventHistory](docs/MessageEventHistory.md)
 - [ElasticEmail::MessageEventHistoryApi5Envelope](docs/MessageEventHistoryApi5Envelope.md)
 - [ElasticEmail::NewApiKey](docs/NewApiKey.md)
 - [ElasticEmail::NewApiKeyApi5Envelope](docs/NewApiKeyApi5Envelope.md)
 - [ElasticEmail::NewSmtpCredential](docs/NewSmtpCredential.md)
 - [ElasticEmail::NewSmtpCredentialApi5Envelope](docs/NewSmtpCredentialApi5Envelope.md)
 - [ElasticEmail::SegmentChanges](docs/SegmentChanges.md)
 - [ElasticEmail::SegmentDetails](docs/SegmentDetails.md)
 - [ElasticEmail::SegmentDetailsApi5Envelope](docs/SegmentDetailsApi5Envelope.md)
 - [ElasticEmail::SegmentDetailsListApi5Envelope](docs/SegmentDetailsListApi5Envelope.md)
 - [ElasticEmail::SegmentToAdd](docs/SegmentToAdd.md)
 - [ElasticEmail::SmtpCredentialChanges](docs/SmtpCredentialChanges.md)
 - [ElasticEmail::SmtpCredentialDetails](docs/SmtpCredentialDetails.md)
 - [ElasticEmail::SmtpCredentialDetailsApi5Envelope](docs/SmtpCredentialDetailsApi5Envelope.md)
 - [ElasticEmail::SmtpCredentialDetailsListApi5Envelope](docs/SmtpCredentialDetailsListApi5Envelope.md)
 - [ElasticEmail::SmtpCredentialToAdd](docs/SmtpCredentialToAdd.md)
 - [ElasticEmail::StatisticsSummary](docs/StatisticsSummary.md)
 - [ElasticEmail::StatisticsSummaryApi5Envelope](docs/StatisticsSummaryApi5Envelope.md)
 - [ElasticEmail::StoredFile](docs/StoredFile.md)
 - [ElasticEmail::StoredFileApi5Envelope](docs/StoredFileApi5Envelope.md)
 - [ElasticEmail::StoredFileListApi5Envelope](docs/StoredFileListApi5Envelope.md)
 - [ElasticEmail::SubaccountCreated](docs/SubaccountCreated.md)
 - [ElasticEmail::SubaccountCreatedApi5Envelope](docs/SubaccountCreatedApi5Envelope.md)
 - [ElasticEmail::SubaccountDetails](docs/SubaccountDetails.md)
 - [ElasticEmail::SubaccountDetailsApi5Envelope](docs/SubaccountDetailsApi5Envelope.md)
 - [ElasticEmail::SubaccountDetailsListApi5Envelope](docs/SubaccountDetailsListApi5Envelope.md)
 - [ElasticEmail::SubaccountStatus](docs/SubaccountStatus.md)
 - [ElasticEmail::SubaccountToAdd](docs/SubaccountToAdd.md)
 - [ElasticEmail::Suppression](docs/Suppression.md)
 - [ElasticEmail::SuppressionApi5Envelope](docs/SuppressionApi5Envelope.md)
 - [ElasticEmail::SuppressionImport](docs/SuppressionImport.md)
 - [ElasticEmail::SuppressionImportApi5Envelope](docs/SuppressionImportApi5Envelope.md)
 - [ElasticEmail::SuppressionListApi5Envelope](docs/SuppressionListApi5Envelope.md)
 - [ElasticEmail::SuppressionType](docs/SuppressionType.md)
 - [ElasticEmail::SuppressionsAdded](docs/SuppressionsAdded.md)
 - [ElasticEmail::SuppressionsAddedApi5Envelope](docs/SuppressionsAddedApi5Envelope.md)
 - [ElasticEmail::SuppressionsToAdd](docs/SuppressionsToAdd.md)
 - [ElasticEmail::TemplateBodyPart](docs/TemplateBodyPart.md)
 - [ElasticEmail::TemplateBodyType](docs/TemplateBodyType.md)
 - [ElasticEmail::TemplateCategoryItem](docs/TemplateCategoryItem.md)
 - [ElasticEmail::TemplateCategoryItemListApi5Envelope](docs/TemplateCategoryItemListApi5Envelope.md)
 - [ElasticEmail::TemplateDetails](docs/TemplateDetails.md)
 - [ElasticEmail::TemplateDetailsApi5Envelope](docs/TemplateDetailsApi5Envelope.md)
 - [ElasticEmail::TemplateDetailsListApi5Envelope](docs/TemplateDetailsListApi5Envelope.md)
 - [ElasticEmail::TemplateListCategory](docs/TemplateListCategory.md)
 - [ElasticEmail::TemplateScope](docs/TemplateScope.md)
 - [ElasticEmail::TemplateToSave](docs/TemplateToSave.md)
 - [ElasticEmail::TemplateType](docs/TemplateType.md)
 - [ElasticEmail::TransactionalEmail](docs/TransactionalEmail.md)
 - [ElasticEmail::TransactionalEmailRecipients](docs/TransactionalEmailRecipients.md)
 - [ElasticEmail::VerificationFile](docs/VerificationFile.md)
 - [ElasticEmail::VerificationFileApi5Envelope](docs/VerificationFileApi5Envelope.md)
 - [ElasticEmail::VerificationFileDownload](docs/VerificationFileDownload.md)
 - [ElasticEmail::VerificationFileDownloadApi5Envelope](docs/VerificationFileDownloadApi5Envelope.md)
 - [ElasticEmail::VerificationFileListApi5Envelope](docs/VerificationFileListApi5Envelope.md)
 - [ElasticEmail::VerificationFileStart](docs/VerificationFileStart.md)
 - [ElasticEmail::VerificationFileStartApi5Envelope](docs/VerificationFileStartApi5Envelope.md)
 - [ElasticEmail::VerificationFileState](docs/VerificationFileState.md)
 - [ElasticEmail::VerificationFileUpload](docs/VerificationFileUpload.md)
 - [ElasticEmail::WebhookChanges](docs/WebhookChanges.md)
 - [ElasticEmail::WebhookDelivery](docs/WebhookDelivery.md)
 - [ElasticEmail::WebhookDetails](docs/WebhookDetails.md)
 - [ElasticEmail::WebhookDetailsApi5Envelope](docs/WebhookDetailsApi5Envelope.md)
 - [ElasticEmail::WebhookDetailsListApi5Envelope](docs/WebhookDetailsListApi5Envelope.md)
 - [ElasticEmail::WebhookEventChanges](docs/WebhookEventChanges.md)
 - [ElasticEmail::WebhookEvents](docs/WebhookEvents.md)
 - [ElasticEmail::WebhookEventsToAdd](docs/WebhookEventsToAdd.md)
 - [ElasticEmail::WebhookToAdd](docs/WebhookToAdd.md)

</details>
<!-- END GENERATED:models -->

## Tests

The `spec/` folder has generated RSpec specs for every API class and model:

```bash
bundle install
bundle exec rspec
```

## Versioning

<!-- BEGIN GENERATED:versioning -->
The SDK follows the Elastic Email API v5. Package versions and release notes are listed on [RubyGems](https://rubygems.org/gems/ElasticEmail/versions) and in [GitHub Releases](https://github.com/ElasticEmail/elasticemail-ruby/releases).

<details>
<summary>Build details</summary>

- API version: 5.0.0
- SDK version: 5.0.0
- Generator version: 7.27.0
- Build package: `org.openapitools.codegen.languages.RubyClientCodegen`

</details>
<!-- END GENERATED:versioning -->

## Contributing

<!-- BEGIN GENERATED:contributing -->
Contributions are welcome! Most of this SDK is generated from the Elastic Email OpenAPI specification, so please read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request.

- 🐛 [Report a bug](https://github.com/ElasticEmail/elasticemail-ruby/issues/new?template=bug_report.md)
- 💡 [Request a feature](https://github.com/ElasticEmail/elasticemail-ruby/issues/new?template=feature_request.md)
- 🔒 [Report a security issue](SECURITY.md)

This project follows the [Contributor Covenant Code of Conduct](CODE_OF_CONDUCT.md).
<!-- END GENERATED:contributing -->

## Support

<!-- BEGIN GENERATED:support -->
> [!IMPORTANT]
> The fastest way to get help is the **chat widget on [elasticemail.com](https://elasticemail.com)**. Our support team can help with your account, sending, deliverability and API questions.

- 💬 [Chat with support on elasticemail.com](https://elasticemail.com) (preferred)
- 📚 [API documentation](https://docs.elasticemail.com/docs/api-reference/v5)
- 🧪 [Examples repository](https://github.com/ElasticEmail/elasticemail-examples)
- 🐛 [GitHub issues](https://github.com/ElasticEmail/elasticemail-ruby/issues), for bugs in this SDK only
<!-- END GENERATED:support -->

## License

<!-- BEGIN GENERATED:license -->
Released under the [MIT License](LICENSE). Copyright © 2021–2026 Elastic Email.
<!-- END GENERATED:license -->
