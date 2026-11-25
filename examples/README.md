# Ruby Snippets

Short, runnable scripts for the Elastic Email REST API v4, written with the [`ElasticEmail`](https://rubygems.org/gems/ElasticEmail) gem. Each script in [`functions/`](functions) does one thing and has a step-by-step readme next to it.

## Prepare your environment

Install Ruby 2.7 or later, then install the gem:

```bash
gem install ElasticEmail
```

Create an API key in your [API settings](https://help.elasticemail.com/en/articles/4799160-api-settings). Each script's header comment and readme name the access level the key needs. The scripts read the key from the `ELASTICEMAIL_API_KEY` environment variable and stop with a message if it isn't set. This prompts for the key without echoing it:

```bash
read -rs ELASTICEMAIL_API_KEY && export ELASTICEMAIL_API_KEY
```

## Prepare a snippet

Open the script and replace the placeholder values with your own, for example:

- the sender, `myemail@domain.com`: it must be on a domain you [verified in your Elastic Email account](https://help.elasticemail.com/en/articles/4934400-how-to-verify-your-domain)
- the recipient, `johnsmith@domain.com`
- template, list and campaign names such as `hello_template`, `Best contacts` or `hello campaign`

## Run a snippet

```bash
cd functions
ruby sendTransactionalEmails.rb
```

To run a snippet against this checkout instead of the installed gem, add the library path: `ruby -I ../../lib sendTransactionalEmails.rb`.

## Snippets

| Snippet | What it does | Access level |
| --- | --- | --- |
| [addCampaign](functions/addCampaign.rb) ([readme](functions/addCampaign.md)) | Creates a campaign, saved as a draft. | ModifyCampaigns |
| [addContacts](functions/addContacts.rb) ([readme](functions/addContacts.md)) | Adds contacts (up to 1000 per request) and puts them on a list. | ModifyContacts |
| [addList](functions/addList.rb) ([readme](functions/addList.md)) | Creates a contact list and adds existing contacts to it by email. | ModifyContacts |
| [addTemplate](functions/addTemplate.rb) ([readme](functions/addTemplate.md)) | Creates a template with an HTML and a plain-text body. | ModifyTemplates |
| [deleteCampaign](functions/deleteCampaign.rb) ([readme](functions/deleteCampaign.md)) | Deletes a campaign by name. Emails already being sent are not cancelled. | ModifyCampaigns |
| [deleteContact](functions/deleteContact.rb) ([readme](functions/deleteContact.md)) | Deletes one contact by email address. | ModifyContacts |
| [deleteContacts](functions/deleteContacts.rb) ([readme](functions/deleteContacts.md)) | Deletes several contacts in one request. | ModifyContacts |
| [deleteList](functions/deleteList.rb) ([readme](functions/deleteList.md)) | Deletes a list by name. The contacts on it are not deleted. | ModifyContacts |
| [deleteTemplate](functions/deleteTemplate.rb) ([readme](functions/deleteTemplate.md)) | Deletes a template by name. | ModifyTemplates |
| [exportContacts](functions/exportContacts.rb) ([readme](functions/exportContacts.md)) | Exports contacts to a downloadable file and prints the download link. | Export |
| [loadCampaign](functions/loadCampaign.rb) ([readme](functions/loadCampaign.md)) | Loads one campaign by name: status, recipients, sender, subject and so on. | ViewCampaigns |
| [loadCampaignsStats](functions/loadCampaignsStats.rb) ([readme](functions/loadCampaignsStats.md)) | Loads delivery statistics for your campaigns, 100 at a time. | ViewChannels |
| [loadChannelsStats](functions/loadChannelsStats.rb) ([readme](functions/loadChannelsStats.md)) | Loads delivery statistics for your channels, 100 at a time. | ViewChannels |
| [loadList](functions/loadList.rb) ([readme](functions/loadList.md)) | Loads one contact list by name. | ViewContacts |
| [loadStatistics](functions/loadStatistics.rb) ([readme](functions/loadStatistics.md)) | Loads basic delivery statistics for the last 30 days. | ViewReports |
| [loadTemplate](functions/loadTemplate.rb) ([readme](functions/loadTemplate.md)) | Loads one template by name. | ViewTemplates |
| [sendBulkEmails](functions/sendBulkEmails.rb) ([readme](functions/sendBulkEmails.md)) | Sends one bulk job with per-recipient merge fields. | SendHttp |
| [sendTransactionalEmails](functions/sendTransactionalEmails.rb) ([readme](functions/sendTransactionalEmails.md)) | Sends a transactional email with an HTML and a plain-text body. | SendHttp |
| [sendTransactionalEmailsWithAttachment](functions/sendTransactionalEmailsWithAttachment.rb) ([readme](functions/sendTransactionalEmailsWithAttachment.md)) | Sends a transactional email with a PDF attachment. | SendHttp |
| [updateCampaign](functions/updateCampaign.rb) ([readme](functions/updateCampaign.md)) | Updates an existing campaign by name. | ModifyCampaigns |
| [uploadContacts](functions/uploadContacts.rb) ([readme](functions/uploadContacts.md)) | Imports contacts from files/contacts.csv into a list. | ModifyContacts |
